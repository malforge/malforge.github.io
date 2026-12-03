using System.Collections.Generic;
using System.Collections.ObjectModel;
using System.Linq;
using System.Threading.Tasks;
using DocGen.Services.Markdown;

namespace DocGen.Services.XmlDocs
{
    internal class Paragraph : XmlDocNode
    {
        public Paragraph(ParagraphType type, IEnumerable<XmlDocNode> content)
        {
            Type = type;
            Content = new ReadOnlyCollection<XmlDocNode>(content?.Where(n => n != null).ToList() ?? new List<XmlDocNode>());
        }

        public ParagraphType Type { get; }

        public ReadOnlyCollection<XmlDocNode> Content { get; }

        public override async Task WriteMarkdown(XmlDocWriteContext context, MarkdownWriter writer)
        {
            await writer.BeginParagraphAsync();
            for (var i = 0; i < Content.Count; i++)
            {
                // A paragraph starts and ends on its words: the space at its edges is the source's line breaks.
                var span = Content[i].GetType() == typeof(Span) ? (Span)Content[i] : null;
                if (span != null && !context.ShouldPreserveWhitespace)
                {
                    var text = MarkdownInline.Collapse(span.TextValue);
                    if (i == 0)
                        text = text.TrimStart();
                    if (i == Content.Count - 1)
                        text = text.TrimEnd();
                    await writer.WriteAsync(text);
                    continue;
                }

                await Content[i].WriteMarkdown(context, writer);
            }

            await writer.EndParagraphAsync();
        }
    }
}