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
;;;; package org.allbinary.animation.text

(defclass TextAnimation (IndexedAnimation)
  ((f_updateMyFontProcessor :initform nil)
   (f_myFontProcessor :initform nil)
   (f_textArrayP :initform nil)
   (f_anchor :initform 0)
   (f_fontHeight :initform 0)
   (f_offsetY :initform 0)
   (f_textChangeListener :initform nil)))

(JR.registerInterfaces (quote TextAnimation) (quote (UpdateMyFontInterface )))

    
(defun TextAnimation.jnew_2 (l_text l_animationBehavior)
  (let ((this (make-instance 'TextAnimation)))
    (TextAnimation.jinit_2 this l_text l_animationBehavior)
    this))

(defun TextAnimation.jinit_2 (this l_text l_animationBehavior)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "IndexedAnimation" 1 this l_animationBehavior)
    (setf (slot-value this 'f_updateMyFontProcessor) (UpdateMyFontProcessor.jnew_1 this))
    (setf (slot-value this 'f_myFontProcessor) (JR.lexicalField this 'f_updateMyFontProcessor))
    (setf (slot-value this 'f_textArrayP) (slot-value (StringUtil.jm_getInstance_0) 'f_ONE_EMPTY_STRING_ARRAY))
    (setf (slot-value this 'f_anchor) (Anchor.jstatic_TOP_LEFT))
    (setf (slot-value this 'f_fontHeight) 0)
    (setf (slot-value this 'f_offsetY) 0)
    (setf (slot-value this 'f_textChangeListener) (TextChangeListener.jm_getInstance_0)) nil)
        (jm_setText_1 this l_text)))
  this)

    
(unless (fboundp 'jm_updateMeasurement_1) (cl-defgeneric jm_updateMeasurement_1 (this p1)))
(cl-defmethod jm_updateMeasurement_1 ((this TextAnimation) l_graphics)
  (let (l_font l_adjustedFontHeight)
    (cl-block jreturn
        (setf l_font (jm_getFont_0 l_graphics))
        (setf (JR.lexicalField this 'f_fontHeight) (jm_getHeight_0 l_font))
        (setf l_adjustedFontHeight (JR.i32 (- (* (float (JR.lexicalField this 'f_fontHeight)) 2.00))))
        (setf (JR.lexicalField this 'f_offsetY) (if (jm_isJOGL_0 (SWTJOGLProcessor.jm_getInstance_0)) l_adjustedFontHeight 0))
        (jm_onMeasure_0 (JR.lexicalField this 'f_textChangeListener))
        (setf (JR.lexicalField this 'f_textChangeListener) (TextChangeListener.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_myFontProcessor) (MyFontProcessor.jm_getInstance_0)))))

    
(unless (fboundp 'jm_nextFrame_0) (cl-defgeneric jm_nextFrame_0 (this)))
(cl-defmethod jm_nextFrame_0 ((this TextAnimation))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_paintXY_3) (cl-defgeneric jm_paintXY_3 (this p1 p2 p3)))
(cl-defmethod jm_paintXY_3 ((this TextAnimation) l_graphics l_x l_y)
  (let ()
    (cl-block jreturn
        (jm_process_1 (JR.lexicalField this 'f_myFontProcessor) l_graphics)
        (jm_paintXYNoUpdate_3 this l_graphics l_x l_y))))

    
(unless (fboundp 'jm_paintXYNoUpdate_3) (cl-defgeneric jm_paintXYNoUpdate_3 (this p1 p2 p3)))
(cl-defmethod jm_paintXYNoUpdate_3 ((this TextAnimation) l_graphics l_x l_y)
  (let (l_size l_index)
    (cl-block jreturn
        (jm_setBasicColorP3_3 (JR.lexicalField this 'f_basicSetColorUtil) l_graphics (jm_getBasicColorP_0 this) (jm_getColor_0 this))
        (setf l_size (length (JR.lexicalField this 'f_textArrayP)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (jm_drawString_4 l_graphics (aref (JR.lexicalField this 'f_textArrayP) l_index) l_x (JR.i32 (+ (JR.i32 (+ l_y (JR.lexicalField this 'f_offsetY))) (JR.i32 (* l_index (JR.lexicalField this 'f_fontHeight))))) (JR.lexicalField this 'f_anchor)))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_setTextWithOnMeasure_2) (cl-defgeneric jm_setTextWithOnMeasure_2 (this p1 p2)))
(cl-defmethod jm_setTextWithOnMeasure_2 ((this TextAnimation) l_text l_textChangeListener)
  (let ()
    (cl-block jreturn
        (jm_setText_1 this l_text)
        (setf (JR.lexicalField this 'f_textChangeListener) l_textChangeListener))))

    
(unless (fboundp 'jm_setText_1) (cl-defgeneric jm_setText_1 (this p1)))
(cl-defmethod jm_setText_1 ((this TextAnimation) l_text)
  (let (l_list l_index l_startIndex l_endIndex l_textArray l_size)
    (cl-block jreturn
        (setf l_list (BasicArrayListD.jnew_0))
        (if (> (length l_text) 0)
            (progn
            (setf l_index 0)
            (setf l_startIndex 0)
            (setf l_endIndex 0)
            (cl-block jbreak (while (>= l_index 0)
                    (cl-block jcontinue
                (setf l_startIndex l_index)
                (setf l_index (JR.indexOf l_text 10 l_startIndex))
                (setf l_endIndex l_index)
                (if (< l_index 0)
                    (progn
                    (setf l_endIndex (length l_text))))
                (jm_add_1 l_list (JR.substring l_text l_startIndex l_endIndex))
                (if (< l_index 0)
                    (progn
                    (cl-return-from jbreak)))
                (setf l_index (JR.i32 (+ l_index 1))))))))
        (if (> (jm_size_0 l_list) 0)
            (progn
            (setf l_textArray (JR.newArray nil (jm_size_0 l_list)))
            (setf l_size (jm_size_0 l_list))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf (aref l_textArray l_index) (jm_get_1 l_list l_index)))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (setf (JR.lexicalField this 'f_textArrayP) l_textArray))
            (progn
            (setf (JR.lexicalField this 'f_textArrayP) (slot-value (StringUtil.jm_getInstance_0) 'f_ONE_EMPTY_STRING_ARRAY))))
        (setf (JR.lexicalField this 'f_myFontProcessor) (JR.lexicalField this 'f_updateMyFontProcessor)))))

    
(unless (fboundp 'jm_getTextArray_0) (cl-defgeneric jm_getTextArray_0 (this)))
(cl-defmethod jm_getTextArray_0 ((this TextAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_textArrayP)))))

    
(unless (fboundp 'jm_getFontHeight_0) (cl-defgeneric jm_getFontHeight_0 (this)))
(cl-defmethod jm_getFontHeight_0 ((this TextAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_fontHeight)))))
(JR.inheritStatics "TextAnimation" "IndexedAnimation")
(JR.inheritStatics "TextAnimation" "UpdateMyFontInterface")


(JR.classPackage "TextAnimation" "org.allbinary.animation.text")

