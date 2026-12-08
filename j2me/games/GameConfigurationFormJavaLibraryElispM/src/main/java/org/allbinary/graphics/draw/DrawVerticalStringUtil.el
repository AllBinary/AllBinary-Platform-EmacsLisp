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
;;;; package org.allbinary.graphics.draw

(defclass DrawVerticalStringUtil (JObject)
  ((f_EMPTY_STRING :initform nil)
   (f_anchor :initform 0)
   (f_charHeight :initform 0)
   (f_offsetY :initform 0)
   (f_offsetXArray :initform nil)))

(defvar DrawVerticalStringUtil.jcell_instance :jnone)
(defun DrawVerticalStringUtil.jstatic_instance ()
  (when (eq DrawVerticalStringUtil.jcell_instance :jnone) (setq DrawVerticalStringUtil.jcell_instance nil) (setq DrawVerticalStringUtil.jcell_instance (DrawVerticalStringUtil.jnew_0)))
  DrawVerticalStringUtil.jcell_instance)
(defun DrawVerticalStringUtil.jset_instance (value) (setq DrawVerticalStringUtil.jcell_instance value))
(gv-define-simple-setter DrawVerticalStringUtil.jstatic_instance DrawVerticalStringUtil.jset_instance)

(defun DrawVerticalStringUtil.jnew_0 ()
  (let ((this (make-instance 'DrawVerticalStringUtil)))
    (DrawVerticalStringUtil.jinit_0 this)
    this))

(defun DrawVerticalStringUtil.jinit_0 (this)
    (setf (slot-value this 'f_EMPTY_STRING) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_anchor) (Anchor.jstatic_TOP_LEFT))
    
    
    (setf (slot-value this 'f_offsetXArray) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_INT_ARRAY))
  this)

    
(defun DrawVerticalStringUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (DrawVerticalStringUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_updateMeasurement_2) (cl-defgeneric jm_updateMeasurement_2 (this p1 p2)))
(cl-defmethod jm_updateMeasurement_2 ((this DrawVerticalStringUtil) l_graphics l_string)
  (let (l_openGLFeatureUtil l_font l_size l_aChar l_offsetXArray l_index)
    (cl-block jreturn
        (setf l_openGLFeatureUtil (OpenGLFeatureUtil.jm_getInstance_0))
        (setf l_font (jm_getFont_0 l_graphics))
        (setf (JR.lexicalField this 'f_charHeight) (jm_getHeight_0 l_font))
        (setf (JR.lexicalField this 'f_offsetY) 0)
        (if (J2MEUtil.jm_isHTML_0)
            (progn
            (setf (JR.lexicalField this 'f_charHeight) (JR.i32 (+ (JR.lexicalField this 'f_charHeight) 1))))
            (if (jm_isAnyThreed_0 l_openGLFeatureUtil)
            (progn
            (setf (JR.lexicalField this 'f_charHeight) (JR.i32 (+ (JR.lexicalField this 'f_charHeight) 2)))
            (if (AndroidUtil.jm_isAndroid_0)
                (progn
                nil)
                (progn
                (setf (JR.lexicalField this 'f_offsetY) (JR.i32 (+ 2 (JR.idiv (JR.i32 (* (JR.lexicalField this 'f_charHeight) 2)) 3)))))))))
        (setf l_size (length l_string))
        (setf l_aChar 0)
        (setf l_offsetXArray (JR.tagArray "I" (JR.newArray 0 l_size)))
        (progn
            (setf l_index (JR.i32 (- l_size 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (setf l_aChar (JR.charAt l_string l_index))
            (if (jm_isAnyThreed_0 l_openGLFeatureUtil)
                (progn
                (setf (aref l_offsetXArray l_index) (JR.idiv (jm_charWidth_1 l_font l_aChar) 2)))))
                (setf l_index (JR.i32 (- l_index 1))))))
        (setf (JR.lexicalField this 'f_offsetXArray) l_offsetXArray))))

    
(unless (fboundp 'jm_paintVerticle_5) (cl-defgeneric jm_paintVerticle_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_paintVerticle_5 ((this DrawVerticalStringUtil) l_graphics l_string l_x l_y l_anchor)
  (let (l_size l_aChar l_index)
    (cl-block jreturn
        (setf l_size (length l_string))
        (setf l_aChar 0)
        (progn
            (setf l_index (JR.i32 (- l_size 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (setf l_aChar (JR.charAt l_string l_index))
            (jm_drawChar_4 l_graphics l_aChar (JR.i32 (+ l_x (aref (JR.lexicalField this 'f_offsetXArray) l_index))) (JR.i32 (+ (JR.i32 (+ l_y (JR.i32 (* (JR.lexicalField this 'f_charHeight) l_index)))) (JR.lexicalField this 'f_offsetY))) l_anchor))
                (setf l_index (JR.i32 (- l_index 1)))))))))

    
(unless (fboundp 'jm_drawCenterString_6) (cl-defgeneric jm_drawCenterString_6 (this p1 p2 p3 p4 p5 p6)))
(cl-defmethod jm_drawCenterString_6 ((this DrawVerticalStringUtil) l_graphics l_string l_offset l_length l_x l_y)
  (let (l_width)
    (cl-block jreturn
        (setf l_width (ash (jm_substringWidth_3 (jm_getFont_0 l_graphics) l_string l_offset l_length) (- (logand 1 31))))
        (condition-case jcaught (progn
            (jm_drawSubstring_6 l_graphics l_string l_offset l_length (JR.i32 (- l_x l_width)) l_y (JR.lexicalField this 'f_anchor))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (PreLogUtil.jm_put_3 (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) "Exception: stringLength: ") (length l_string)) " offset: ") l_offset) " currentLength: ") l_length)) this "drawCenterString"))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_drawCenterStrings_5) (cl-defgeneric jm_drawCenterStrings_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_drawCenterStrings_5 ((this DrawVerticalStringUtil) l_graphics l_stringArray l_maxWidth l_x l_y)
  (let (l_extraLines l_string l_width l_minTotalLines l_linePortion l_offset l_currentLength l_size l_index)
    (cl-block jreturn
        (setf l_extraLines 0)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (length l_stringArray))
                (cl-block jcontinue
            (setf l_string (aref l_stringArray l_index))
            (if (not (eq l_string (JR.lexicalField this 'f_EMPTY_STRING)))
                (progn
                (setf l_width (jm_stringWidth_1 (jm_getFont_0 l_graphics) l_string))
                (setf l_minTotalLines 1)
                (if (> l_width l_maxWidth)
                    (progn
                    (setf l_minTotalLines (JR.i32 (+ (JR.idiv l_width l_maxWidth) 1)))))
                (setf l_linePortion (JR.idiv (length l_string) l_minTotalLines))
                (setf l_offset 0)
                (setf l_currentLength l_linePortion)
                (setf l_size (length l_string))
                (cl-block jbreak (while (< l_offset l_size)
                        (cl-block jcontinue
                    (if (> (JR.i32 (+ l_offset l_currentLength)) l_size)
                        (progn
                        (setf l_currentLength (JR.i32 (- l_size l_offset)))))
                    (if (/= (JR.i32 (+ l_offset l_currentLength)) l_size)
                        (progn
                        (cl-block jbreak (while (and (> l_currentLength 0) (/= (jm_charAt_1 (aref l_stringArray l_index) (JR.i32 (+ l_offset l_currentLength))) 32))
                                (cl-block jcontinue
                            (setf l_currentLength (JR.i32 (- l_currentLength 1))))))
                        (if (<= l_currentLength 4)
                            (progn
                            (setf l_currentLength l_linePortion)))))
                    (jm_drawCenterString_6 this l_graphics l_string l_offset l_currentLength l_x (JR.i32 (+ l_y (JR.i32 (* (JR.i32 (+ l_index (prog1 l_extraLines (setf l_extraLines (JR.i32 (+ l_extraLines 1)))))) (JR.lexicalField this 'f_charHeight))))))
                    (setf l_offset (JR.i32 (+ l_offset l_currentLength)))
                    (setf l_currentLength l_linePortion))))
                (setf l_extraLines (JR.i32 (- l_extraLines 1))))))
                (setf l_index (JR.i32 (+ l_index 1)))))))))


(JR.classPackage "DrawVerticalStringUtil" "org.allbinary.graphics.draw")

