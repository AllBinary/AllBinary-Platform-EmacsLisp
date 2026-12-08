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

;AndroidToJ2ME
(defclass AboutPaintable (Paintable)
  ((f_displayInfoSingleton :initform nil)
   (f_ABOUT :initform nil)
   (f_info :initform nil)
   (f_developers :initform nil)
   (f_paintableArray :initform nil)
   (f_myFontProcessor :initform nil)
   (f_charHeight :initform 0)
   (f_aboutBeginWidth :initform 0)
   (f_infoBeginWidth :initform nil)
   (f_developersBeginWidth :initform nil)
   (f_anchor :initform 0)))

(JR.registerInterfaces (quote AboutPaintable) (quote (UpdateMyFontInterface )))

    
(defun AboutPaintable.jm_getInstance_2 (l_info l_developers)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AboutPaintable.jnew_2 l_info l_developers)))))

    
(defun AboutPaintable.jnew_2 (l_info l_developers)
  (let ((this (make-instance 'AboutPaintable)))
    (AboutPaintable.jinit_2 this l_info l_developers)
    this))

(defun AboutPaintable.jinit_2 (this l_info l_developers)
  (JR.superInit "Paintable" 0 this)
    (setf (slot-value this 'f_displayInfoSingleton) (DisplayInfoSingleton.jm_getInstance_0))
    (setf (slot-value this 'f_ABOUT) (slot-value (CanvasStrings.jm_getInstance_0) 'f_ABOUT))
    
    
    (setf (slot-value this 'f_paintableArray) (vector this))
    (setf (slot-value this 'f_myFontProcessor) (UpdateMyFontProcessor.jnew_1 this))
    
    
    
    
    (setf (slot-value this 'f_anchor) (Anchor.jstatic_TOP_LEFT))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_info) l_info)
        (setf (JR.lexicalField this 'f_infoBeginWidth) (JR.tagArray "I" (JR.newArray 0 (length (JR.lexicalField this 'f_info)))))
        (setf (JR.lexicalField this 'f_developers) l_developers)
        (setf (JR.lexicalField this 'f_developersBeginWidth) (JR.tagArray "I" (JR.newArray 0 (length (JR.lexicalField this 'f_developers)))))))
  this)

    
(unless (fboundp 'jm_updateMeasurement_1) (cl-defgeneric jm_updateMeasurement_1 (this p1)))
(cl-defmethod jm_updateMeasurement_1 ((this AboutPaintable) l_graphics)
  (let (l_font l_infoSize l_index l_size)
    (cl-block jreturn
        (setf l_font (jm_getFont_0 l_graphics))
        (setf (JR.lexicalField this 'f_charHeight) (jm_getHeight_0 l_font))
        (setf (JR.lexicalField this 'f_aboutBeginWidth) (ash (jm_stringWidth_1 l_font (JR.lexicalField this 'f_ABOUT)) (- (logand 1 31))))
        (setf l_infoSize (length (JR.lexicalField this 'f_info)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_infoSize)
                (cl-block jcontinue
            (setf (aref (JR.lexicalField this 'f_infoBeginWidth) l_index) (ash (jm_stringWidth_1 l_font (aref (JR.lexicalField this 'f_info) l_index)) (- (logand 1 31)))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (setf l_size (length (JR.lexicalField this 'f_developers)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf (aref (JR.lexicalField this 'f_developersBeginWidth) l_index) (ash (jm_stringWidth_1 l_font (aref (JR.lexicalField this 'f_developers) l_index)) (- (logand 1 31)))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (setf (JR.lexicalField this 'f_myFontProcessor) (MyFontProcessor.jm_getInstance_0)))))

    
(unless (fboundp 'jm_getPaintableArrayInstance_0) (cl-defgeneric jm_getPaintableArrayInstance_0 (this)))
(cl-defmethod jm_getPaintableArrayInstance_0 ((this AboutPaintable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_paintableArray)))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this AboutPaintable) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let (l_halfWidth l_infoSize l_index l_size)
    (cl-block jreturn
        (jm_process_1 (JR.lexicalField this 'f_myFontProcessor) l_graphics)
        (setf l_halfWidth (jm_getLastHalfWidth_0 (JR.lexicalField this 'f_displayInfoSingleton)))
        (jm_drawString_4 l_graphics (JR.lexicalField this 'f_ABOUT) (JR.i32 (- l_halfWidth (JR.lexicalField this 'f_aboutBeginWidth))) (JR.i32 (* 2 (JR.lexicalField this 'f_charHeight))) (JR.lexicalField this 'f_anchor))
        (setf l_infoSize (length (JR.lexicalField this 'f_info)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_infoSize)
                (cl-block jcontinue
            (jm_drawString_4 l_graphics (aref (JR.lexicalField this 'f_info) l_index) (JR.i32 (- l_halfWidth (aref (JR.lexicalField this 'f_infoBeginWidth) l_index))) (JR.i32 (* (JR.i32 (+ 4 l_index)) (JR.lexicalField this 'f_charHeight))) (JR.lexicalField this 'f_anchor)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (setf l_size (length (JR.lexicalField this 'f_developers)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (jm_drawString_4 l_graphics (aref (JR.lexicalField this 'f_developers) l_index) (JR.i32 (- l_halfWidth (aref (JR.lexicalField this 'f_developersBeginWidth) l_index))) (JR.i32 (* (JR.i32 (+ (JR.i32 (+ 5 l_infoSize)) l_index)) (JR.lexicalField this 'f_charHeight))) (JR.lexicalField this 'f_anchor)))
                (setf l_index (JR.i32 (+ l_index 1))))))))))
(JR.inheritStatics "AboutPaintable" "Paintable")
(JR.inheritStatics "AboutPaintable" "UpdateMyFontInterface")


(JR.classPackage "AboutPaintable" "org.allbinary.game.paint")

