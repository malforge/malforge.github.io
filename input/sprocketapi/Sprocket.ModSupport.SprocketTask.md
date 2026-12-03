**Assembly:** Sprocket.ModSupport.dll

```csharp
public sealed class SprocketTask
```

Represents one run of a mod's awaitable action on one block, which a program waits on until the mod ends it.

## Remarks

Make one with `new SprocketTask()`, which runs until the mod ends it, or with [Delay(double)](Sprocket.ModSupport.SprocketTask@Delay), [Polled(Func<bool>)](Sprocket.ModSupport.SprocketTask@Polled), [Completed](Sprocket.ModSupport.SprocketTask@Completed), [Failed(SprocketFailure)](Sprocket.ModSupport.SprocketTask@Failed), [Then(Func<SprocketTask>)](Sprocket.ModSupport.SprocketTask@Then), [WhenAll(IEnumerable<SprocketTask>)](Sprocket.ModSupport.SprocketTask@WhenAll) or [WhenAny(IEnumerable<SprocketTask>)](Sprocket.ModSupport.SprocketTask@WhenAny). Make and end it on the game's main thread.  
  
A task ends exactly once. The first of [Complete()](Sprocket.ModSupport.SprocketTask@Complete), [Fail(SprocketFailure)](Sprocket.ModSupport.SprocketTask@Fail), [Conflicted(SprocketFailure)](Sprocket.ModSupport.SprocketTask@Conflicted) or [Cancel()](Sprocket.ModSupport.SprocketTask@Cancel) decides how it ended, and later calls are ignored. Once Sprocket has stopped the task through [Cancelling](Sprocket.ModSupport.SprocketTask@Cancelling), it ends as cancelled whichever of them ends it.

## Events

|Member|Description|
|---|---|
|[Cancelling](Sprocket.ModSupport.SprocketTask@Cancelling)|Occurs when Sprocket stops the task, with the reason it stopped it.|

## Properties

|Member|Description|
|---|---|
|[static Completed](Sprocket.ModSupport.SprocketTask@Completed)|Gets a new task that has already completed.|
|[Failure](Sprocket.ModSupport.SprocketTask@Failure)|Gets the failure the task ended with, where it failed or conflicted.|
|[IsEnded](Sprocket.ModSupport.SprocketTask@IsEnded)|Gets whether the task has ended, whichever way it ended.|
|[Outcome](Sprocket.ModSupport.SprocketTask@Outcome)|Gets how the task ended: `completed`, `failed`, `conflicted` or `cancelled`, or null while it runs.|

## Constructors

|Member|Description|
|---|---|
|[SprocketTask()](Sprocket.ModSupport.SprocketTask@.ctor)||

## Methods

|Member|Description|
|---|---|
|[static Delay(double)](Sprocket.ModSupport.SprocketTask@Delay)|Returns a task that completes once seconds of game time have passed.|
|[static Failed(SprocketFailure)](Sprocket.ModSupport.SprocketTask@Failed)|Returns a task that has already failed with failure.|
|[static Polled(Func<bool>)](Sprocket.ModSupport.SprocketTask@Polled)|Returns a task that completes once condition returns true, asked on Sprocket's own cadence while a program waits on it.|
|[static Polled(Func<bool>, Func<SprocketFailure?>)](Sprocket.ModSupport.SprocketTask@Polled)||
|[static WhenAll(IEnumerable<SprocketTask>)](Sprocket.ModSupport.SprocketTask@WhenAll)|Returns a task that completes once all of tasks have completed.|
|[static WhenAny(IEnumerable<SprocketTask>)](Sprocket.ModSupport.SprocketTask@WhenAny)|Returns a task that ends as the first of tasks to end, whichever way that one ended.|
|[Cancel()](Sprocket.ModSupport.SprocketTask@Cancel)|Notifies Sprocket that the task has stopped, after Sprocket asked for it through [Cancelling](Sprocket.ModSupport.SprocketTask@Cancelling).|
|[Complete()](Sprocket.ModSupport.SprocketTask@Complete)|Notifies Sprocket that the task is done, so the program waiting on it moves on.|
|[Conflicted(SprocketFailure)](Sprocket.ModSupport.SprocketTask@Conflicted)|Notifies Sprocket that something outside the task took over, such as a player changing the block by hand, for the reason failure gives.|
|[Ended(Action)](Sprocket.ModSupport.SprocketTask@Ended)|Calls ending once the task has ended, whichever way it ended.|
|[Fail(SprocketFailure)](Sprocket.ModSupport.SprocketTask@Fail)|Notifies Sprocket that the task failed, for the reason failure gives.|
|[Stuck(SprocketText)](Sprocket.ModSupport.SprocketTask@Stuck)|Notifies Sprocket that the task is stuck, with message as the reason players see on the waiting step.|
|[Then(Func<SprocketTask>)](Sprocket.ModSupport.SprocketTask@Then)|Returns a task that runs this one, then the one next makes once this one has completed.|

