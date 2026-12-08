;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;; 
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;; 
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;; 
;;;; Created By: Travis Berthelot
;;;;  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.displayable.canvas

(defclass DemoCanvasBasicStartInputProcessor (BasicMenuInputProcessor)
  ())

    
(defun DemoCanvasBasicStartInputProcessor.jnew_2 (l_gameKeyEventList l_gameCanvas)
  (let ((this (make-instance 'DemoCanvasBasicStartInputProcessor)))
    (DemoCanvasBasicStartInputProcessor.jinit_2 this l_gameKeyEventList l_gameCanvas)
    this))

(defun DemoCanvasBasicStartInputProcessor.jinit_2 (this l_gameKeyEventList l_gameCanvas)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BasicMenuInputProcessor" 3 this l_gameKeyEventList (JR.i32 (- 1)) l_gameCanvas) nil)))
  this)

    
(unless (fboundp 'jm_processInputList_0) (cl-defgeneric jm_processInputList_0 (this)))
(cl-defmethod jm_processInputList_0 ((this DemoCanvasBasicStartInputProcessor))
  (let (l_list l_size l_gameKeyEvent l_index)
    (cl-block jreturn
        (setf l_list (jm_getGameKeyEventList_0 this))
        (setf l_size (jm_size_0 l_list))
        (setf l_gameKeyEvent nil)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_gameKeyEvent (aref (slot-value l_list 'f_objectArray) l_index))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "Start GameKey: ") (jm_toString_1 (StringUtil.jm_getInstance_0) l_gameKeyEvent))) this (slot-value (GameInputStrings.jm_getInstance_0) 'f_PROCESS_INPUT)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (jm_commandAction_2 (jm_getCustomCommandListener_0 (jm_getCanvas_0 this)) (slot-value (GameCommandsFactory.jm_getInstance_0) 'f_START_COMMAND) (NullCanvas.jstatic_NULL_CANVAS))
        (cl-return-from jreturn l_size))))
(JR.inheritStatics "DemoCanvasBasicStartInputProcessor" "BasicMenuInputProcessor")


(JR.classPackage "DemoCanvasBasicStartInputProcessor" "org.allbinary.game.displayable.canvas")

