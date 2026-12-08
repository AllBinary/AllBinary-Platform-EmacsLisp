;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.animation

(defclass FillAnimation (IndexedAnimation)
  ((f_pixelBuffer :initform nil)
   (f_width :initform 0)
   (f_height :initform 0)))

    
(defun FillAnimation.jnew_4 (l_pixelBuffer l_width l_height l_animationBehavior)
  (let ((this (make-instance 'FillAnimation)))
    (FillAnimation.jinit_4 this l_pixelBuffer l_width l_height l_animationBehavior)
    this))

(defun FillAnimation.jinit_4 (this l_pixelBuffer l_width l_height l_animationBehavior)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "IndexedAnimation" 1 this l_animationBehavior)
    
    
     nil)
        (setf (JR.lexicalField this 'f_width) 100)
        (setf (JR.lexicalField this 'f_height) 100)
        (setf (JR.lexicalField this 'f_pixelBuffer) l_pixelBuffer)))
  this)

    
(unless (fboundp 'jm_setBasicColorP_1) (cl-defgeneric jm_setBasicColorP_1 (this p1)))
(cl-defmethod jm_setBasicColorP_1 ((this FillAnimation) l_basicColor)
  (let (l_changed)
    (cl-block jreturn
        (setf l_changed nil)
        (if (or (null (jm_getBasicColorP_0 this)) (/= (jm_intValue_0 (jm_getBasicColorP_0 this)) (jm_intValue_0 l_basicColor)))
            (progn
            (setf l_changed t)))
        (JR.superCall (quote IndexedAnimation) (function jm_setBasicColorP_1) this l_basicColor)
        (if l_changed
            (progn
            (jm_updateModifiers_0 this))))))

    
(unless (fboundp 'jm_changeBasicColor_1) (cl-defgeneric jm_changeBasicColor_1 (this p1)))
(cl-defmethod jm_changeBasicColor_1 ((this FillAnimation) l_basicColor)
  (let (l_changed)
    (cl-block jreturn
        (setf l_changed nil)
        (if (or (null (jm_getChangeBasicColor_0 this)) (/= (jm_intValue_0 (jm_getChangeBasicColor_0 this)) (jm_intValue_0 l_basicColor)))
            (progn
            (setf l_changed t)))
        (JR.superCall (quote IndexedAnimation) (function jm_changeBasicColor_1) this l_basicColor)
        (if l_changed
            (progn
            (jm_updateModifiers_0 this))))))

    
(unless (fboundp 'jm_setAlpha_1) (cl-defgeneric jm_setAlpha_1 (this p1)))
(cl-defmethod jm_setAlpha_1 ((this FillAnimation) l_alpha)
  (let (l_changed)
    (cl-block jreturn
        (setf l_changed nil)
        (if (not (eq (JR.lexicalField this 'f_alphaP) l_alpha))
            (progn
            (setf l_changed t)))
        (JR.superCall (quote IndexedAnimation) (function jm_setAlpha_1) this l_alpha)
        (if l_changed
            (progn
            (jm_updateModifiers_0 this))))))

    
(unless (fboundp 'jm_setScale_2) (cl-defgeneric jm_setScale_2 (this p1 p2)))
(cl-defmethod jm_setScale_2 ((this FillAnimation) l_scaleX l_scaleY)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_setMaxScale_2) (cl-defgeneric jm_setMaxScale_2 (this p1 p2)))
(cl-defmethod jm_setMaxScale_2 ((this FillAnimation) l_maxScaleX l_maxScaleY)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_updateModifiers_0) (cl-defgeneric jm_updateModifiers_0 (this)))
(cl-defmethod jm_updateModifiers_0 ((this FillAnimation))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this FillAnimation) l_g)
  (let ()
    (cl-block jreturn
        (jm_drawRGB_8 l_g (JR.lexicalField this 'f_pixelBuffer) 0 (JR.lexicalField this 'f_width) 0 0 (JR.lexicalField this 'f_width) (JR.lexicalField this 'f_height) t))))
(JR.inheritStatics "FillAnimation" "IndexedAnimation")


(JR.classPackage "FillAnimation" "org.allbinary.animation")

