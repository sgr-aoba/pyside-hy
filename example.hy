(import PySide6.QtWidgets [QApplication QMainWindow QWidget QLabel QPushButton QVBoxLayout])
(import PySide6.QtGui [QShortcut QKeySequence])

(defn main []
  (let [app (QApplication)
        window (QMainWindow)
        widget (QWidget)
        layout (QVBoxLayout)
        label (QLabel "Hello, PySide6 with Hy!")
        button (QPushButton "Click Me")
        shortcut (QShortcut (QKeySequence "Ctrl+Q") window)
        cnt 0]
    (button.clicked.connect
      (fn []
        (nonlocal cnt)
        (+= cnt 1)
        (label.setText f"Button Clicked {cnt} times!")))
    (shortcut.activated.connect (fn [] (window.close) (app.quit)))
    (layout.addWidget label)
    (layout.addWidget button)
    (widget.setLayout layout)
    (window.setCentralWidget widget)
    (.resize window 400 200)
    (.show window)
    (.exec app)))
