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
;;;; package org.allbinary.game.paint.help

(defclass HelpPaintable (Paintable)
  ((f_displayInfo :initform nil)
   (f_updateMyFontProcessor :initform nil)
   (f_myFontProcessor :initform nil)
   (f_anchor :initform 0)
   (f_title :initform nil)
   (f_inputInfo :initform nil)
   (f_basicColor :initform nil)
   (f_titleBeginWidth :initform 0)
   (f_beginWidthArray :initform nil)
   (f_charHeight :initform 0)))

(JR.registerInterfaces (quote HelpPaintable) (quote (UpdateMyFontInterface )))

    
(defun HelpPaintable.jnew_3 (l_title l_backgroundBasicColor l_basicColor)
  (let ((this (make-instance 'HelpPaintable)))
    (HelpPaintable.jinit_3 this l_title l_backgroundBasicColor l_basicColor)
    this))

(defun HelpPaintable.jinit_3 (this l_title l_backgroundBasicColor l_basicColor)
  (JR.superInit "Paintable" 0 this)
    (setf (slot-value this 'f_displayInfo) (DisplayInfoSingleton.jm_getInstance_0))
    (setf (slot-value this 'f_updateMyFontProcessor) (UpdateMyFontProcessor.jnew_1 this))
    (setf (slot-value this 'f_myFontProcessor) (JR.lexicalField this 'f_updateMyFontProcessor))
    (setf (slot-value this 'f_anchor) (Anchor.jstatic_TOP_LEFT))
    
    (setf (slot-value this 'f_inputInfo) (jm_getArrayInstance_0 (StringUtil.jm_getInstance_0)))
    
    
    (setf (slot-value this 'f_beginWidthArray) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_INT_ARRAY))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_title) l_title)
        (setf (JR.lexicalField this 'f_basicColor) l_basicColor)))
  this)

    
(unless (fboundp 'jm_updateMeasurement_1) (cl-defgeneric jm_updateMeasurement_1 (this p1)))
(cl-defmethod jm_updateMeasurement_1 ((this HelpPaintable) l_graphics)
  (let (l_font l_size l_index)
    (cl-block jreturn
        (setf l_font (jm_getFont_0 l_graphics))
        (setf (JR.lexicalField this 'f_titleBeginWidth) (ash (jm_stringWidth_1 l_font (JR.lexicalField this 'f_title)) (- (logand 1 31))))
        (setf (JR.lexicalField this 'f_charHeight) (jm_getHeight_0 l_font))
        (setf l_size (length (JR.lexicalField this 'f_inputInfo)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf (aref (JR.lexicalField this 'f_beginWidthArray) l_index) (ash (jm_stringWidth_1 l_font (aref (JR.lexicalField this 'f_inputInfo) l_index)) (- (logand 1 31)))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (setf (JR.lexicalField this 'f_myFontProcessor) (MyFontProcessor.jm_getInstance_0)))))

    
(unless (fboundp 'jm_setInputInfoP_1) (cl-defgeneric jm_setInputInfoP_1 (this p1)))
(cl-defmethod jm_setInputInfoP_1 ((this HelpPaintable) l_inputInfo)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_inputInfo) l_inputInfo)
        (setf (JR.lexicalField this 'f_beginWidthArray) (JR.tagArray "I" (JR.newArray 0 (length (JR.lexicalField this 'f_inputInfo)))))
        (setf (JR.lexicalField this 'f_myFontProcessor) (JR.lexicalField this 'f_updateMyFontProcessor)))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this HelpPaintable) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let (l_halfWidth l_size l_index)
    (cl-block jreturn
        (jm_process_1 (JR.lexicalField this 'f_myFontProcessor) l_graphics)
        (setf l_halfWidth (jm_getLastHalfWidth_0 (JR.lexicalField this 'f_displayInfo)))
        (jm_setColor_1 l_graphics (jm_intValue_0 (JR.lexicalField this 'f_basicColor)))
        (jm_drawString_4 l_graphics (JR.lexicalField this 'f_title) (JR.i32 (- l_halfWidth (JR.lexicalField this 'f_titleBeginWidth))) (JR.lexicalField this 'f_charHeight) (JR.lexicalField this 'f_anchor))
        (setf l_size (length (JR.lexicalField this 'f_inputInfo)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (jm_drawString_4 l_graphics (aref (JR.lexicalField this 'f_inputInfo) l_index) (JR.i32 (- l_halfWidth (aref (JR.lexicalField this 'f_beginWidthArray) l_index))) (JR.i32 (* (JR.i32 (+ l_index 3)) (JR.lexicalField this 'f_charHeight))) (JR.lexicalField this 'f_anchor)))
                (setf l_index (JR.i32 (+ l_index 1))))))))))
(JR.inheritStatics "HelpPaintable" "Paintable")
(JR.inheritStatics "HelpPaintable" "UpdateMyFontInterface")


(JR.classPackage "HelpPaintable" "org.allbinary.game.paint.help")

