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
;;;; package org.allbinary.game.score

(defclass HighScoresCanvasInputProcessor (PlayerGameInput)
  ((f_highScoresCanvas :initform nil)))

    
(defun HighScoresCanvasInputProcessor.jnew_1 (l_highScoresCanvas)
  (let ((this (make-instance 'HighScoresCanvasInputProcessor)))
    (HighScoresCanvasInputProcessor.jinit_1 this l_highScoresCanvas)
    this))

(defun HighScoresCanvasInputProcessor.jinit_1 (this l_highScoresCanvas)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "PlayerGameInput" 3 this (BasicArrayListD.jnew_0) (BasicArrayListD.jnew_0) (JR.i32 (- 1)))
     nil)
        (setf (JR.lexicalField this 'f_highScoresCanvas) l_highScoresCanvas)))
  this)

    
(unless (fboundp 'jm_open_0) (cl-defgeneric jm_open_0 (this)))
(cl-defmethod jm_open_0 ((this HighScoresCanvasInputProcessor))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_close_0) (cl-defgeneric jm_close_0 (this)))
(cl-defmethod jm_close_0 ((this HighScoresCanvasInputProcessor))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_onPressGameKeyEvent_1) (cl-defgeneric jm_onPressGameKeyEvent_1 (this p1)))
(cl-defmethod jm_onPressGameKeyEvent_1 ((this HighScoresCanvasInputProcessor) l_gameKeyEvent)
  (if (or (and l_gameKeyEvent (with-no-warnings (cl-next-method-p)) (cl-find-class 'GameKeyEvent) (not (JR.instanceOf l_gameKeyEvent 'GameKeyEvent)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote PlayerGameInput) (function jm_onPressGameKeyEvent_1) this l_gameKeyEvent)
        (jm_update_0 this)))))

    
(unless (fboundp 'jm_onDownGameKeyEvent_1) (cl-defgeneric jm_onDownGameKeyEvent_1 (this p1)))
(cl-defmethod jm_onDownGameKeyEvent_1 ((this HighScoresCanvasInputProcessor) l_gameKeyEvent)
  (if (or (and l_gameKeyEvent (with-no-warnings (cl-next-method-p)) (cl-find-class 'GameKeyEvent) (not (JR.instanceOf l_gameKeyEvent 'GameKeyEvent)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote PlayerGameInput) (function jm_onDownGameKeyEvent_1) this l_gameKeyEvent)
        (jm_update_0 this)))))

    
(unless (fboundp 'jm_onUpGameKeyEvent_1) (cl-defgeneric jm_onUpGameKeyEvent_1 (this p1)))
(cl-defmethod jm_onUpGameKeyEvent_1 ((this HighScoresCanvasInputProcessor) l_gameKeyEvent)
  (if (or (and l_gameKeyEvent (with-no-warnings (cl-next-method-p)) (cl-find-class 'GameKeyEvent) (not (JR.instanceOf l_gameKeyEvent 'GameKeyEvent)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote PlayerGameInput) (function jm_onUpGameKeyEvent_1) this l_gameKeyEvent)
        (jm_update_0 this)))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this HighScoresCanvasInputProcessor) l_graphics)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getHighScoresCanvas_0) (cl-defgeneric jm_getHighScoresCanvas_0 (this)))
(cl-defmethod jm_getHighScoresCanvas_0 ((this HighScoresCanvasInputProcessor))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_highScoresCanvas)))))
(JR.inheritStatics "HighScoresCanvasInputProcessor" "PlayerGameInput")


(JR.classPackage "HighScoresCanvasInputProcessor" "org.allbinary.game.score")

