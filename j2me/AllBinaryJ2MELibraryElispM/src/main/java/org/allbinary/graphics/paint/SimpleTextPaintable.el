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
;;;; package org.allbinary.graphics.paint

(defclass SimpleTextPaintable (Paintable)
  ((f_displayInfoSingleton :initform nil)
   (f_updateMyFontProcessor :initform nil)
   (f_myFontProcessor :initform nil)
   (f_text :initform nil)
   (f_basicColor :initform nil)
   (f_topScoresWidth :initform 0)
   (f_fontHeight :initform 0)
   (f_anchor :initform 0)))

(JR.registerInterfaces (quote SimpleTextPaintable) (quote (UpdateMyFontInterface )))

    
(defun SimpleTextPaintable.jnew_2 (l_text l_basicColor)
  (let ((this (make-instance 'SimpleTextPaintable)))
    (SimpleTextPaintable.jinit_2 this l_text l_basicColor)
    this))

(defun SimpleTextPaintable.jinit_2 (this l_text l_basicColor)
  (JR.superInit "Paintable" 0 this)
    (setf (slot-value this 'f_displayInfoSingleton) (DisplayInfoSingleton.jm_getInstance_0))
    (setf (slot-value this 'f_updateMyFontProcessor) (UpdateMyFontProcessor.jnew_1 this))
    (setf (slot-value this 'f_myFontProcessor) (JR.lexicalField this 'f_updateMyFontProcessor))
    
    
    (setf (slot-value this 'f_topScoresWidth) 0)
    (setf (slot-value this 'f_fontHeight) 0)
    (setf (slot-value this 'f_anchor) (Anchor.jstatic_TOP_LEFT))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_text) l_text)
        (setf (JR.lexicalField this 'f_basicColor) l_basicColor)))
  this)

    
(unless (fboundp 'jm_updateMeasurement_1) (cl-defgeneric jm_updateMeasurement_1 (this p1)))
(cl-defmethod jm_updateMeasurement_1 ((this SimpleTextPaintable) l_graphics)
  (let (l_font)
    (cl-block jreturn
        (setf l_font (jm_getFont_0 l_graphics))
        (setf (JR.lexicalField this 'f_topScoresWidth) (ash (jm_stringWidth_1 l_font (JR.lexicalField this 'f_text)) (- (logand 1 31))))
        (setf (JR.lexicalField this 'f_fontHeight) (jm_getHeight_0 l_font))
        (setf (JR.lexicalField this 'f_myFontProcessor) (MyFontProcessor.jm_getInstance_0)))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this SimpleTextPaintable) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let (l_width)
    (cl-block jreturn
        (jm_process_1 (JR.lexicalField this 'f_myFontProcessor) l_graphics)
        (setf l_width (aref (jm_getLast_0 (JR.lexicalField this 'f_displayInfoSingleton)) (slot-value (JR.lexicalField this 'f_displayInfoSingleton) 'f_WIDTH)))
        (jm_setColor_1 l_graphics (jm_intValue_0 (jm_getBasicColorP_0 this)))
        (jm_drawString_4 l_graphics (JR.lexicalField this 'f_text) (JR.i32 (- (ash l_width (- (logand 1 31))) (JR.lexicalField this 'f_topScoresWidth))) (JR.lexicalField this 'f_fontHeight) (JR.lexicalField this 'f_anchor))))))

    
(unless (fboundp 'jm_setBasicColorP_1) (cl-defgeneric jm_setBasicColorP_1 (this p1)))
(cl-defmethod jm_setBasicColorP_1 ((this SimpleTextPaintable) l_basicColor)
  (if (or (and l_basicColor (with-no-warnings (cl-next-method-p)) (cl-find-class 'BasicColor) (not (JR.instanceOf l_basicColor 'BasicColor)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_basicColor) l_basicColor)))))

    
(unless (fboundp 'jm_getBasicColorP_0) (cl-defgeneric jm_getBasicColorP_0 (this)))
(cl-defmethod jm_getBasicColorP_0 ((this SimpleTextPaintable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_basicColor)))))

    
(unless (fboundp 'jm_setText_1) (cl-defgeneric jm_setText_1 (this p1)))
(cl-defmethod jm_setText_1 ((this SimpleTextPaintable) l_text)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_text) l_text)
        (setf (JR.lexicalField this 'f_myFontProcessor) (JR.lexicalField this 'f_updateMyFontProcessor)))))

    
(unless (fboundp 'jm_getText_0) (cl-defgeneric jm_getText_0 (this)))
(cl-defmethod jm_getText_0 ((this SimpleTextPaintable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_text)))))
(JR.inheritStatics "SimpleTextPaintable" "Paintable")
(JR.inheritStatics "SimpleTextPaintable" "UpdateMyFontInterface")


(JR.classPackage "SimpleTextPaintable" "org.allbinary.graphics.paint")

