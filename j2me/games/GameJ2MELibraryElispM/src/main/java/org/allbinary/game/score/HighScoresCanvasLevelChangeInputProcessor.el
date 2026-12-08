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

(defclass HighScoresCanvasLevelChangeInputProcessor (HighScoresCanvasInputProcessor)
  ((f_displayInfoSingleton :initform nil)
   (f_INSTRUCTIONS :initform nil)
   (f_myFontProcessor :initform nil)
   (f_anchor :initform 0)
   (f_fontHeight :initform 0)))

(JR.registerInterfaces (quote HighScoresCanvasLevelChangeInputProcessor) (quote (UpdateMyFontInterface )))

    
(defun HighScoresCanvasLevelChangeInputProcessor.jnew_1 (l_highScoresCanvas)
  (let ((this (make-instance 'HighScoresCanvasLevelChangeInputProcessor)))
    (HighScoresCanvasLevelChangeInputProcessor.jinit_1 this l_highScoresCanvas)
    this))

(defun HighScoresCanvasLevelChangeInputProcessor.jinit_1 (this l_highScoresCanvas)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "HighScoresCanvasInputProcessor" 1 this l_highScoresCanvas)
    (setf (slot-value this 'f_displayInfoSingleton) (DisplayInfoSingleton.jm_getInstance_0))
    (setf (slot-value this 'f_INSTRUCTIONS) "(Right = Next Track, Left = Previous Track)")
    (setf (slot-value this 'f_myFontProcessor) (UpdateMyFontProcessor.jnew_1 this))
    (setf (slot-value this 'f_anchor) (Anchor.jstatic_TOP_LEFT))
    (setf (slot-value this 'f_fontHeight) 0) nil)))
  this)

    
(unless (fboundp 'jm_updateMeasurement_1) (cl-defgeneric jm_updateMeasurement_1 (this p1)))
(cl-defmethod jm_updateMeasurement_1 ((this HighScoresCanvasLevelChangeInputProcessor) l_graphics)
  (let (l_font)
    (cl-block jreturn
        (setf l_font (jm_getFont_0 l_graphics))
        (setf (JR.lexicalField this 'f_fontHeight) (jm_getHeight_0 l_font))
        (setf (JR.lexicalField this 'f_myFontProcessor) (MyFontProcessor.jm_getInstance_0)))))

    
(unless (fboundp 'jm_open_0) (cl-defgeneric jm_open_0 (this)))
(cl-defmethod jm_open_0 ((this HighScoresCanvasLevelChangeInputProcessor))
  (let ()
    (cl-block jreturn
        (jm_addListener_1 (GameKeyEventHandler.jm_getInstance_0) this))))

    
(unless (fboundp 'jm_close_0) (cl-defgeneric jm_close_0 (this)))
(cl-defmethod jm_close_0 ((this HighScoresCanvasLevelChangeInputProcessor))
  (let ()
    (cl-block jreturn
        (jm_removeListener_1 (GameKeyEventHandler.jm_getInstance_0) this))))

    
(unless (fboundp 'jm_update_0) (cl-defgeneric jm_update_0 (this)))
(cl-defmethod jm_update_0 ((this HighScoresCanvasLevelChangeInputProcessor))
  (let (l_list l_size l_anyType l_key l_index)
    (cl-block jreturn
        (setf l_list (jm_getGameKeyEventList_0 this))
        (setf l_size (jm_size_0 l_list))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_anyType (aref (slot-value l_list 'f_objectArray) l_index))
            (setf l_key (GameKeyEventUtil.jm_getKey_1 l_anyType))
            (if (= l_key (Canvas.jstatic_RIGHT))
                (progn
                (jm_nextGameLevel_0 (jm_getGameInfo_0 (jm_getHighScoresCanvas_0 this))))
                (if (= l_key (Canvas.jstatic_LEFT))
                (progn
                (jm_previousGameLevel_0 (jm_getGameInfo_0 (jm_getHighScoresCanvas_0 this))))))
            (jm_executeUpdate_0 (jm_getHighScoresCanvas_0 this)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (jm_clear_0 l_list))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this HighScoresCanvasLevelChangeInputProcessor) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let (l_width l_topScoresWidth)
    (cl-block jreturn
        (jm_process_1 (JR.lexicalField this 'f_myFontProcessor) l_graphics)
        (setf l_width (jm_getLastWidth_0 (JR.lexicalField this 'f_displayInfoSingleton)))
        (setf l_topScoresWidth (ash (jm_stringWidth_1 (jm_getFont_0 l_graphics) (JR.lexicalField this 'f_INSTRUCTIONS)) (- (logand 1 31))))
        (jm_drawString_4 l_graphics (JR.lexicalField this 'f_INSTRUCTIONS) (JR.i32 (- (ash l_width (- (logand 1 31))) l_topScoresWidth)) (JR.i32 (* (JR.lexicalField this 'f_fontHeight) 2)) (JR.lexicalField this 'f_anchor))))))
(JR.inheritStatics "HighScoresCanvasLevelChangeInputProcessor" "HighScoresCanvasInputProcessor")
(JR.inheritStatics "HighScoresCanvasLevelChangeInputProcessor" "UpdateMyFontInterface")


(JR.classPackage "HighScoresCanvasLevelChangeInputProcessor" "org.allbinary.game.score")

