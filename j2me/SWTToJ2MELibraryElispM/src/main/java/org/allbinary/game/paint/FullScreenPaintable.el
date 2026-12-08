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
;;;; package org.allbinary.game.paint

;SwtToJ2ME
(defclass FullScreenPaintable (Paintable)
  ((f_displayInfo :initform nil)
   (f_myFontProcessor :initform nil)
   (f_FULLSCREEN_TEXT :initform nil)
   (f_anchor :initform 0)
   (f_Y :initform 0)
   (f_beginWidth :initform 0)))

(JR.registerInterfaces (quote FullScreenPaintable) (quote (UpdateMyFontInterface )))

    
(defun FullScreenPaintable.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (FullScreenPaintable.jnew_0)))))

    
(defun FullScreenPaintable.jnew_0 ()
  (let ((this (make-instance 'FullScreenPaintable)))
    (FullScreenPaintable.jinit_0 this)
    this))

(defun FullScreenPaintable.jinit_0 (this)
  (JR.superInit "Paintable" 0 this)
    (setf (slot-value this 'f_displayInfo) (DisplayInfoSingleton.jm_getInstance_0))
    (setf (slot-value this 'f_myFontProcessor) (UpdateMyFontProcessor.jnew_1 this))
    (setf (slot-value this 'f_FULLSCREEN_TEXT) "F11 - Toggle Fullscreen")
    (setf (slot-value this 'f_anchor) (Anchor.jstatic_TOP_LEFT))
    
    
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_updateMeasurement_1) (cl-defgeneric jm_updateMeasurement_1 (this p1)))
(cl-defmethod jm_updateMeasurement_1 ((this FullScreenPaintable) l_graphics)
  (let (l_font)
    (cl-block jreturn
        (setf l_font (jm_getFont_0 l_graphics))
        (setf (JR.lexicalField this 'f_Y) (JR.i32 (* 4 (jm_getHeight_0 l_font))))
        (setf (JR.lexicalField this 'f_beginWidth) (ash (jm_stringWidth_1 l_font (JR.lexicalField this 'f_FULLSCREEN_TEXT)) (- (logand 1 31))))
        (setf (JR.lexicalField this 'f_myFontProcessor) (MyFontProcessor.jm_getInstance_0)))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this FullScreenPaintable) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let (l_halfWidth l_height)
    (cl-block jreturn
        (jm_process_1 (JR.lexicalField this 'f_myFontProcessor) l_graphics)
        (setf l_halfWidth (jm_getLastHalfWidth_0 (JR.lexicalField this 'f_displayInfo)))
        (setf l_height (jm_getLastHeight_0 (JR.lexicalField this 'f_displayInfo)))
        (jm_drawString_4 l_graphics (JR.lexicalField this 'f_FULLSCREEN_TEXT) (JR.i32 (- l_halfWidth (JR.lexicalField this 'f_beginWidth))) (JR.i32 (- l_height (JR.lexicalField this 'f_Y))) (JR.lexicalField this 'f_anchor))))))
(JR.inheritStatics "FullScreenPaintable" "Paintable")
(JR.inheritStatics "FullScreenPaintable" "UpdateMyFontInterface")


(JR.classPackage "FullScreenPaintable" "org.allbinary.game.paint")

