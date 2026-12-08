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
;;;; package org.allbinary.animation.vector

(defclass AdjustedCircleAnimation (CircleAnimation)
  ((f_xAdjustment :initform 0)
   (f_yAdjustment :initform 0)))

    
(defun AdjustedCircleAnimation.jm_createAnimation_5 (l_width l_height l_xAdjustment l_yAdjustment l_basicColor)
  (let (l_adjustedCircleAnimation)
    (cl-block jreturn
        (setf l_adjustedCircleAnimation (AdjustedCircleAnimation.jnew_3 l_width l_height l_basicColor))
        (jm_initXY_2 l_adjustedCircleAnimation l_xAdjustment l_yAdjustment)
        (cl-return-from jreturn l_adjustedCircleAnimation))))

    
(defun AdjustedCircleAnimation.jm_createW_4 (l_width l_height l_innerWidth l_basicColor)
  (let (l_adjustedCircleAnimation)
    (cl-block jreturn
        (setf l_adjustedCircleAnimation (AdjustedCircleAnimation.jnew_3 l_width l_height l_basicColor))
        (jm_init_1 l_adjustedCircleAnimation l_innerWidth)
        (cl-return-from jreturn l_adjustedCircleAnimation))))

    
(defun AdjustedCircleAnimation.jnew_3 (l_width l_height l_basicColor)
  (let ((this (make-instance 'AdjustedCircleAnimation)))
    (AdjustedCircleAnimation.jinit_3 this l_width l_height l_basicColor)
    this))

(defun AdjustedCircleAnimation.jinit_3 (this l_width l_height l_basicColor)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "CircleAnimation" 3 this l_width l_height l_basicColor)
    
     nil)))
  this)

    
(unless (fboundp 'jm_initXY_2) (cl-defgeneric jm_initXY_2 (this p1 p2)))
(cl-defmethod jm_initXY_2 ((this AdjustedCircleAnimation) l_xAdjustment l_yAdjustment)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_xAdjustment) l_xAdjustment)
        (setf (JR.lexicalField this 'f_yAdjustment) l_yAdjustment))))

    
(unless (fboundp 'jm_init_1) (cl-defgeneric jm_init_1 (this p1)))
(cl-defmethod jm_init_1 ((this AdjustedCircleAnimation) l_innerWidth)
  (let (l_widthPortion)
    (cl-block jreturn
        (if (AndroidUtil.jm_isAndroid_0)
            (progn
            (setf l_widthPortion (JR.idiv (JR.i32 (* (JR.idiv l_innerWidth 3) 10)) 7))
            (setf (JR.lexicalField this 'f_xAdjustment) (JR.i32 (- (JR.i32 (- (ash (JR.lexicalField this 'f_width) (- (logand 1 31))) l_widthPortion)))))
            (setf (JR.lexicalField this 'f_yAdjustment) (JR.lexicalField this 'f_xAdjustment)))
            (progn
            (setf (JR.lexicalField this 'f_xAdjustment) (JR.i32 (- (JR.i32 (- (ash (JR.lexicalField this 'f_width) (- (logand 1 31))) l_innerWidth)))))
            (setf (JR.lexicalField this 'f_yAdjustment) (JR.lexicalField this 'f_xAdjustment)))))))

    
(unless (fboundp 'jm_paintXY_3) (cl-defgeneric jm_paintXY_3 (this p1 p2 p3)))
(cl-defmethod jm_paintXY_3 ((this AdjustedCircleAnimation) l_graphics l_x l_y)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_setBasicColorP3_3 (JR.lexicalField this 'f_basicSetColorUtil) l_graphics (jm_getBasicColorP_0 this) (jm_getColor_0 this))
        (jm_drawArc_6 l_graphics (JR.i32 (+ l_x (JR.lexicalField this 'f_xAdjustment))) (JR.i32 (+ l_y (JR.lexicalField this 'f_yAdjustment))) (JR.lexicalField this 'f_width) (JR.lexicalField this 'f_height) 0 (JR.lexicalField this 'f_TOTAL_ANGLE))))))
(JR.inheritStatics "AdjustedCircleAnimation" "CircleAnimation")


(JR.classPackage "AdjustedCircleAnimation" "org.allbinary.animation.vector")

