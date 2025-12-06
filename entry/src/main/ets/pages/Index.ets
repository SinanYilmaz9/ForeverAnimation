@Entry
@Component
struct ForeverAnimation {
  @State scaleValue: number = 0.8;
  @State opacityValue: number = 0.5;

  private friendName: string = "Erol \n Kaftanoglu";

  build() {
    Stack() {
      // 1. Outer Circle (Spreading Light)
      Circle()
        .width(180)
        .height(180)
        .fill(Color.Red)
        .opacity(this.opacityValue)
        .scale({ x: this.scaleValue, y: this.scaleValue })
        .animation({
          duration: 1500,
          curve: Curve.EaseInOut,
          playMode: PlayMode.Alternate,
          iterations: -1 // -1: forever loop
        })

      // 2. Internal Fixed Circle (Ground)
      Circle()
        .width(120)
        .height(120)
        .fill(Color.Black)


      Column() {
        Text(this.friendName)
          .fontSize(23)
          .fontWeight(FontWeight.Bold)
          .fontColor(Color.White)
          .fontFamily('HarmonyOS Sans')

        Text("∞")
          .fontSize(16)
          .fontColor(Color.Gray)
          .margin({ top: 4 })
      }
    }
    .width('100%')
    .height('100%')
    .backgroundColor(Color.Black)
    .onAppear(() => {
      // trigger animation when app launched
      this.scaleValue = 1.2;
      this.opacityValue = 0.1;
    })
  }
}