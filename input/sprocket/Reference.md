# Reference

Namespace `Sprocket.ModSupport`. Every `id` is lowercase words joined by underscores (`ride_height`), is stored in players' programs, and must not change once the mod is released.

## SprocketModSupport

```csharp
static IDisposable Register(SprocketMod mod, Action<SprocketModBuilder> build)
```

Registers the mod with Sprocket. `build` runs once Sprocket answers, whichever of the two loads first. In a world without Sprocket it never runs.

- Call it from a session component's `LoadData` or later, on every machine. Dispose the result in `UnloadData`, which withdraws the registration.
- A bad namespace or a missing name throws from `Register`.
- A mistake inside `build` refuses the registration: `IsRegistered` is false, `Refusal` says why, and the game log has a line starting `[Sprocket]`. Other mods are not affected.

The result is a `SprocketRegistration`:

| Member | |
|---|---|
| `bool IsRegistered` | Whether Sprocket took the registration. |
| `string Refusal` | Why Sprocket refused it, or `null`. |

## SprocketMod

| Field | |
|---|---|
| `string Namespace` | Unique to the mod: the author's name and the mod's, joined by a dot, `yourname.your_mod`. Every id is in this namespace. A namespace another mod has already registered is refused. Never changed once released. |
| `string Name` | The mod's name, shown to players. Required. |
| `string Author` | The mod's author, shown to players. |

## SprocketModBuilder

```csharp
SprocketBlock Block(string blockType, params string[] subtypes)
```

The blocks the following members are for.

- `blockType`: the block definition's `TypeId`, with or without `MyObjectBuilder_` (`Door`, `MyObjectBuilder_Door`).
- `subtypes`: the definitions' `SubtypeId`s. With none, every block of `blockType` and of every type built on it. With some, exactly the blocks of `blockType` with those subtypes.

```csharp
SprocketType DefineType(string id, params string[] words)
SprocketEnumType<T> DefineType<T>() where T : struct
SprocketEnumType<T> DefineType<T>(string id) where T : struct
SprocketEnumType<T> DefineType<T>(string id, params string[] words) where T : struct
```

A type whose values are a fixed list of words, for `Choice` members and options.

- `id`: the type's id. Without it, made from the enum's name: `LiftMode` is `lift_mode`.
- `words`: the words as programs write them, in order. Without them, made from the enum's members' names: `KilometersPerHour` is `kilometers_per_hour`. Given with an enum, one word per member, in order.
- Every word needs a name for players, given with `Naming`, or the registration is refused.
- Words are stored in programs. A word may be added after release, never removed or renamed. For an enum type without written words, renaming an enum member renames its word.

```csharp
SprocketType Type(string fullName)
```

A type defined by Sprocket or another mod, by its full name: `sprocket.door_status`. A member using a type that is never registered is not offered.

## SprocketType, SprocketEnumType&lt;T&gt;

| Member | |
|---|---|
| `Naming(string word, string name)` | Sets the name players read for `word`. |
| `Naming(T value, string name)` | Sets the name players read for the word that stands for `value`. Enum types only. |
| `string Word(T value)` | Returns the word that stands for `value`. Enum types only. |
| `T Value(string word)` | Returns the value `word` stands for, or `default(T)` if it stands for none. Enum types only. |
| `string Namespace`, `Id`, `FullName` | The type's namespace, id, and both joined: `yourname.your_mod.lift_mode`. |
| `string[] Words` | The words, in order. Empty for a type named with `Type`. |

Every method taking a name also takes a `MyStringId`, read from the mod's own texts.

## SprocketBlock

### Values

```csharp
SprocketMember Flag(string id, Func<IMyTerminalBlock, bool> read, Action<IMyTerminalBlock, bool> write = null)
SprocketMember Real(string id, Func<IMyTerminalBlock, double> read, Action<IMyTerminalBlock, double> write = null)
SprocketMember Integer(string id, Func<IMyTerminalBlock, long> read, Action<IMyTerminalBlock, long> write = null)
SprocketMember Text(string id, Func<IMyTerminalBlock, string> read, Action<IMyTerminalBlock, string> write = null)
SprocketMember Color(string id, Func<IMyTerminalBlock, Color> read, Action<IMyTerminalBlock, Color> write = null)
SprocketMember Duration(string id, Func<IMyTerminalBlock, TimeSpan> read, Action<IMyTerminalBlock, TimeSpan> write = null)
SprocketMember Choice(string id, SprocketType type, Func<IMyTerminalBlock, string> read, Action<IMyTerminalBlock, string> write = null)
SprocketMember Choice<T>(string id, SprocketEnumType<T> type, Func<IMyTerminalBlock, T> read, Action<IMyTerminalBlock, T> write = null)
```

A value programs read, and set where `write` is given.

- `read`: returns the value on the block. Called when a program reads it, and on Sprocket's own cadence for a value that is not `Announced`.
- `write`: sets the value on the block. Omitted, the value is read-only.
- `Choice`: `read` returns one of `type`'s words (or the enum value), and `write` is given one.

### Functions

```csharp
SprocketMember Real<T1>(string id, SprocketOption<T1> o1, Func<IMyTerminalBlock, T1, double> read)
SprocketMember Real<T1, T2>(string id, SprocketOption<T1> o1, SprocketOption<T2> o2, Func<IMyTerminalBlock, T1, T2, double> read)
SprocketMember Integer<T1>(string id, SprocketOption<T1> o1, Func<IMyTerminalBlock, T1, long> read)
SprocketMember Flag<T1>(string id, SprocketOption<T1> o1, Func<IMyTerminalBlock, T1, bool> read)
SprocketMember Text<T1>(string id, SprocketOption<T1> o1, Func<IMyTerminalBlock, T1, string> read)
SprocketMember Choice<T1>(string id, SprocketType type, SprocketOption<T1> o1, Func<IMyTerminalBlock, T1, string> read)
```

A read-only value that takes options, which the player fills in where the program reads it. `read` is given the block and the options' values.

### Actions

```csharp
SprocketMember Action(string id, Action<IMyTerminalBlock> run)
SprocketMember Action<T1>(string id, SprocketOption<T1> o1, Action<IMyTerminalBlock, T1> run)
SprocketMember Action<T1, T2>(string id, SprocketOption<T1> o1, SprocketOption<T2> o2, Action<IMyTerminalBlock, T1, T2> run)
SprocketMember Action<T1, T2, T3>(string id, SprocketOption<T1> o1, SprocketOption<T2> o2, SprocketOption<T3> o3, Action<IMyTerminalBlock, T1, T2, T3> run)
```

An action done at once. `run` is given the block and the options' values. Runs on the server.

### Awaitables

```csharp
SprocketMember Awaitable(string id, Func<IMyTerminalBlock, SprocketTask> start)
SprocketMember Awaitable<T1>(string id, SprocketOption<T1> o1, Func<IMyTerminalBlock, T1, SprocketTask> start)
SprocketMember Awaitable<T1, T2>(string id, SprocketOption<T1> o1, SprocketOption<T2> o2, Func<IMyTerminalBlock, T1, T2, SprocketTask> start)
SprocketMember Awaitable<T1, T2, T3>(string id, SprocketOption<T1> o1, SprocketOption<T2> o2, SprocketOption<T3> o3, Func<IMyTerminalBlock, T1, T2, T3, SprocketTask> start)
```

An operation that runs over many ticks. `start` begins it on the block and returns the task a program can wait on; the mod ends the task (see SprocketTask). Runs on the server.

```csharp
SprocketMember Awaitable(string id, Action<IMyTerminalBlock> kick)
SprocketMember Awaitable<T1>(string id, SprocketOption<T1> o1, Action<IMyTerminalBlock, T1> kick)
SprocketMember Awaitable<T1, T2>(string id, SprocketOption<T1> o1, SprocketOption<T2> o2, Action<IMyTerminalBlock, T1, T2> kick)
```

The same, for a block with no event to end a task from. `kick` begins it, and Sprocket asks `PolledDone` on its own cadence until it holds. `PolledDone` is required.

### Signals

```csharp
SprocketSignal DefineSignal(string id)
```

A moment the mod raises on a block, which starts the automation waiting on it.

### Game members and narrower sets

```csharp
SprocketMember Whitelist(string gameId)
SprocketBlock Subtypes(params string[] subtypes)
SprocketMember Override(string id)
```

- `Whitelist`: puts the block's own terminal action or property `gameId` in Sprocket's organized list. The id is the game's. One the block does not have is logged and left out.
- `Subtypes`: the blocks of this set with the given subtypes, of exactly this set's type. They have every member this set has.
- `Override`: changes the details (`Named`, `Described`, `Unit` and so on) of the member `id` this set inherits, for this set only.

### Groups

```csharp
SprocketBlock InGroup(string heading)
SprocketBlock InGroup(SprocketGroup group)
```

The heading these blocks' values and actions are listed under: one of the mod's own, or one of Sprocket's (`SprocketGroup.Power`, `Movement`, `Opening`, `Locking`, `Flight`, `Stock`, `Air`, `LifeSupport`, `Gas`, `Fuel`, `Production`, `Repair`, `Weapons`, `Detection`, `Automation`, `Signals`, `Appearance`, `Screen`, `Sound`, `Identity`, `State`, `Behavior`, `Usage`, `Access`, `Other`). A member's own `InGroup` wins.

## SprocketMember

Every method returns the member, so they chain.

| Method | |
|---|---|
| `Named(string name, string description)` | Sets the name players read in sentences, and the description shown in its tooltip. Required on every member except `Whitelist` and `Override`, or the registration is refused. |
| `Described(string description)` | Sets the description alone, keeping the inherited name. Used with `Override`. |
| `Reading(string on, string off)` | Sets how a flag reads in a sentence when it is on and when it is off, such as `"has grip"` and `"has no grip"`. Required on every flag, or the registration is refused. |
| `Joined(string join)` | Sets the word placed between the value and its block, in place of "of". `Joined("on")` makes it read "the load on Hover 1". |
| `Unit(string unit)` | Sets the unit players see after the number, such as `"m/s"`. Does not convert anything: your callbacks read and write the number in that unit. |
| `Percent()` | Shows the number to players as 0 to 100 %. Your callbacks still read and write it as 0 to 1. |
| `Range(double least, double most)` | Sets the lowest and highest value players can give. For a percentage, give them as 0 to 1. |
| `Range(Func<IMyTerminalBlock, double> least, Func<IMyTerminalBlock, double> most)` | Sets the lowest and highest value per block, asked from the block each time. Asked on the machine where the player edits, so on a client too: answer from what a client knows. |
| `InGroup(...)` | Lists this member under its own heading, in place of the block's. |
| `Announced()` | Tells Sprocket that your mod calls `Changed` every time the value changes, so Sprocket stops checking it on its own. Does not call anything itself: a change you do not report is a change programs miss. |
| `Changed(IMyTerminalBlock block)` | Notifies Sprocket that the value may have changed on `block`, so everything reading it is checked again now. |
| `Taking(params ISprocketOption[] options)` | Describes the values a whitelisted action takes, so players can fill them in. Give every one of them, in the order the game declares them. |
| `PolledDone(Func<IMyTerminalBlock, bool> done)` | For an `Awaitable` made with `kick`: completes the task once `done` returns true for the block. Sprocket asks it repeatedly while a program waits, which costs on every look. |
| `PolledFailure(Func<IMyTerminalBlock, bool> fails, SprocketFailure failure)` | For an `Awaitable` made with `kick`: fails the task with `failure` once `fails` returns true, if it is not done yet. |
| `Cancelling(Action<IMyTerminalBlock, SprocketCancel> stopping)` | For an `Awaitable` made with `kick`: calls `stopping` when Sprocket stops the task. Stop what `kick` began, right away. |

Every method taking text also takes a `MyStringId`, except `Joined` and `Unit`.

## SprocketSignal

| Member | |
|---|---|
| `Named(string name, string description)` | Sets the name players read, and the description in its tooltip. Required, or the registration is refused. |
| `InGroup(...)` | Lists the signal under a heading. |
| `Raise(IMyTerminalBlock block)` | Raises the signal on `block`, which starts every sequence waiting on it there. Call it on the server: a raise on a client is ignored. A raise where nothing waits costs nothing. |

## Option

```csharp
Option.Real(string name)                                // SprocketOption<double>
Option.Integer(string name)                             // SprocketOption<long>
Option.Flag(string name)                                // SprocketOption<bool>
Option.Text(string name)                                // SprocketOption<string>
Option.Color(string name)                               // SprocketOption<Color>
Option.Duration(string name)                            // SprocketOption<TimeSpan>
Option.Choice(string name, SprocketType type)           // SprocketOption<string>
Option.Choice<T>(string name, SprocketEnumType<T> type) // SprocketOption<T>
```

An option the player fills in on the step. `name` is what the field is called. Each also takes a `MyStringId`.

| Method | |
|---|---|
| `Unit(string unit)` | Sets the unit players see after the value. Does not convert anything. |
| `Percent()` | Has players give the value as 0 to 100 %. Your callback is given it as 0 to 1. Without a `Range`, players can give 0 to 100 %. |
| `Range(double least, double most)` | Sets the lowest and highest value players can give. |
| `Range(Func<IMyTerminalBlock, double> least, Func<IMyTerminalBlock, double> most)` | Sets the lowest and highest value per block. Asked on the machine where the player edits. Does not guarantee what your callback is given: clamp it yourself. |

## SprocketTask

A task ends exactly once. The first of `Complete`, `Fail`, `Conflicted` or `Cancel` decides how it ended, and later calls are ignored.

| Member | |
|---|---|
| `new SprocketTask()` | Makes a task that runs until your mod ends it with one of the methods below. |
| `Complete()` | Notifies Sprocket that the task is done. The program waiting on it moves on. |
| `Fail(SprocketFailure failure)` | Notifies Sprocket that the task failed, for the reason `failure` gives. The sequence stops with that failure, unless the program catches it. |
| `Conflicted(SprocketFailure failure)` | Notifies Sprocket that something outside the task took over, such as a player changing the block by hand. The sequence stops, and players see `failure` as a warning rather than an error. |
| `Cancel()` | Notifies Sprocket that the task has stopped, after Sprocket asked through `Cancelling`. Call it as soon as the task has stopped. |
| `Stuck(string message)` | Notifies Sprocket that the task is stuck, with `message` as the reason players see on the waiting step. Does not mean that the task has failed: it keeps running, and the program keeps waiting. Call `Stuck(null)` once it is moving again, which clears the reason. |
| `event Action<SprocketCancel> Cancelling` | Raised when Sprocket stops the task. Stop the work right away, then call `Cancel()`. A task that has not ended a second later is logged as a guideline breach. |
| `Ended(Action ending)` | Calls `ending` once the task has ended, whichever way it ended. Calls it right away if the task has already ended. Use it to unhook your events. |
| `bool IsEnded`, `string Outcome`, `SprocketFailure Failure` | Whether the task has ended, how it ended, and the failure it ended with, if any. |
| `Then(Func<SprocketTask> next)` | A task running this one, then the one `next` makes once this completes. Ends as either fails, conflicts or is cancelled. |
| `static WhenAll(IEnumerable<SprocketTask> tasks)` | Completes once all of `tasks` have; ends as the first that does not. |
| `static WhenAny(IEnumerable<SprocketTask> tasks)` | Ends as the first of `tasks` to end, and asks the others to stop. |
| `static Delay(double seconds)` | Completes after `seconds` of game time. |
| `static Polled(Func<bool> condition)` | Completes once `condition` holds, asked on Sprocket's cadence while a program waits. |
| `static Polled(Func<bool> condition, Func<SprocketFailure?> failing)` | The same, failing as `failing` says where it returns a failure. |
| `static Completed` | A task already done. |
| `static Failed(SprocketFailure failure)` | A task already failed. |

## SprocketFailure

```csharp
new SprocketFailure(string id, string message)
new SprocketFailure(string id, MyStringId message)
```

How an awaitable can end badly. `id` is what programs catch it by; `message` is what players read. Define each one once, as a `static readonly` field, and reuse it. A bad `id` throws.

## SprocketCancel

`SprocketCancelCause Cause`, why Sprocket stopped the task:

| Cause | |
|---|---|
| `Stopped` | A player pressed stop, or the program stopped the sequence. |
| `SwitchedOff` | A player switched the logic system off. |
| `BlockGone` | The block is gone. |
| `Unloaded` | The world is unloading. |
| `Aborted` | The program ended the sequence with `abort`. |
| `Failed` | Something else in the sequence failed. |
