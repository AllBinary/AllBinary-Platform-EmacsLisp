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
;;;; package org.allbinary.animation.image

(defclass AllBinaryNoFlickerAndroidImageRotationAnimation (ImageBaseRotationAnimation)
  ((f_imageModifierUtil :initform nil)
   (f_androidImageUtil :initform nil)
   (f_matrix :initform nil)
   (f_halfWidth :initform 0)
   (f_halfHeight :initform 0)
   (f_increment :initform 0)
   (f_originalImage :initform nil)
   (f_twoImages :initform nil)
   (f_imageToShow :initform nil)
   (f_bufferedImageIndex :initform 0)))

    
(defun AllBinaryNoFlickerAndroidImageRotationAnimation.jnew_5 (l_originalImage l_image l_angleInfo l_totalAngle l_animationBehavior)
  (let ((this (make-instance 'AllBinaryNoFlickerAndroidImageRotationAnimation)))
    (AllBinaryNoFlickerAndroidImageRotationAnimation.jinit_5 this l_originalImage l_image l_angleInfo l_totalAngle l_animationBehavior)
    this))

(defun AllBinaryNoFlickerAndroidImageRotationAnimation.jinit_5 (this l_originalImage l_image l_angleInfo l_totalAngle l_animationBehavior)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "ImageBaseRotationAnimation" 4 this l_image l_angleInfo l_totalAngle l_animationBehavior)
    (setf (slot-value this 'f_imageModifierUtil) (ImageModifierUtil.jm_getInstanceOrCreate_0))
    (setf (slot-value this 'f_androidImageUtil) (AndroidImageUtil.jm_getInstance_0))
    (setf (slot-value this 'f_matrix) (Matrix.jnew_0))
    
    
    
    
    (setf (slot-value this 'f_twoImages) (JR.newArray nil 2))
    
     nil)
        (setf (JR.lexicalField this 'f_originalImage) l_originalImage)
        (setf (JR.lexicalField this 'f_halfWidth) (ash (jm_getWidth_0 l_image) (- (logand 1 31))))
        (setf (JR.lexicalField this 'f_halfHeight) (ash (jm_getHeight_0 l_image) (- (logand 1 31))))
        (setf (JR.lexicalField this 'f_increment) (jm_getAngleIncrement_0 (jm_getAngleIncrementInfo_0 (JR.lexicalField this 'f_angleInfo))))
        (setf (JR.lexicalField this 'f_imageToShow) l_image)
        (setf (aref (JR.lexicalField this 'f_twoImages) 0) l_image)
        (setf (aref (JR.lexicalField this 'f_twoImages) 1) (jm_createImage_1 (ImageCopyUtil.jm_getInstance_0) l_image))))
  this)

    
(unless (fboundp 'jm_setBasicColorP_1) (cl-defgeneric jm_setBasicColorP_1 (this p1)))
(cl-defmethod jm_setBasicColorP_1 ((this AllBinaryNoFlickerAndroidImageRotationAnimation) l_basicColor)
  (let (l_changed)
    (cl-block jreturn
        (setf l_changed nil)
        (if (or (null (jm_getBasicColorP_0 this)) (/= (jm_intValue_0 (jm_getBasicColorP_0 this)) (jm_intValue_0 l_basicColor)))
            (progn
            (jm_setColor_4 (JR.lexicalField this 'f_imageModifierUtil) (JR.lexicalField this 'f_originalImage) (JR.lexicalField this 'f_imageToShow) 0 l_basicColor)
            (setf l_changed t)))
        (JR.superCall (quote ImageBaseRotationAnimation) (function jm_setBasicColorP_1) this l_basicColor)
        (if l_changed
            (progn
            (jm_setRotate_3 (JR.lexicalField this 'f_matrix) 0.0 (float (JR.lexicalField this 'f_halfWidth)) (float (JR.lexicalField this 'f_halfHeight)))
            (jm_updateImage_0 this))))))

    
(unless (fboundp 'jm_changeBasicColor_1) (cl-defgeneric jm_changeBasicColor_1 (this p1)))
(cl-defmethod jm_changeBasicColor_1 ((this AllBinaryNoFlickerAndroidImageRotationAnimation) l_basicColor)
  (let ()
    (cl-block jreturn
        (jm_setBasicColorP_1 this l_basicColor))))

    
(unless (fboundp 'jm_setAlpha_1) (cl-defgeneric jm_setAlpha_1 (this p1)))
(cl-defmethod jm_setAlpha_1 ((this AllBinaryNoFlickerAndroidImageRotationAnimation) l_alpha)
  (let (l_changed)
    (cl-block jreturn
        (setf l_changed nil)
        (if (not (eq (JR.lexicalField this 'f_alphaP) l_alpha))
            (progn
            (setf l_changed t)))
        (JR.superCall (quote ImageBaseRotationAnimation) (function jm_setAlpha_1) this l_alpha)
        (jm_setAlpha_4 (JR.lexicalField this 'f_imageModifierUtil) (JR.lexicalField this 'f_originalImage) (JR.lexicalField this 'f_imageToShow) 0 (JR.lexicalField this 'f_alphaP))
        (if l_changed
            (progn
            (jm_setRotate_3 (JR.lexicalField this 'f_matrix) 0.0 (float (JR.lexicalField this 'f_halfWidth)) (float (JR.lexicalField this 'f_halfHeight)))
            (jm_updateImage_0 this))))))

    
(unless (fboundp 'jm_nextRotation_0) (cl-defgeneric jm_nextRotation_0 (this)))
(cl-defmethod jm_nextRotation_0 ((this AllBinaryNoFlickerAndroidImageRotationAnimation))
  (let ()
    (cl-block jreturn
        (JR.superCall (quote ImageBaseRotationAnimation) (function jm_nextRotation_0) this)
        (jm_setRotate_3 (JR.lexicalField this 'f_matrix) (float (JR.lexicalField this 'f_increment)) (float (JR.lexicalField this 'f_halfWidth)) (float (JR.lexicalField this 'f_halfHeight)))
        (jm_updateImage_0 this))))

    
(unless (fboundp 'jm_previousRotation_0) (cl-defgeneric jm_previousRotation_0 (this)))
(cl-defmethod jm_previousRotation_0 ((this AllBinaryNoFlickerAndroidImageRotationAnimation))
  (let ()
    (cl-block jreturn
        (JR.superCall (quote ImageBaseRotationAnimation) (function jm_previousRotation_0) this)
        (jm_setRotate_3 (JR.lexicalField this 'f_matrix) (float (JR.i32 (- (JR.lexicalField this 'f_increment)))) (float (JR.lexicalField this 'f_halfWidth)) (float (JR.lexicalField this 'f_halfHeight)))
        (jm_updateImage_0 this))))

    
(unless (fboundp 'jm_updateImage_0) (cl-defgeneric jm_updateImage_0 (this)))
(cl-defmethod jm_updateImage_0 ((this AllBinaryNoFlickerAndroidImageRotationAnimation))
  (let ()
    (cl-block jreturn
        (jm_rotate_4 (JR.lexicalField this 'f_androidImageUtil) (aref (JR.lexicalField this 'f_twoImages) (JR.lexicalField this 'f_bufferedImageIndex)) (JR.lexicalField this 'f_originalImage) (JR.lexicalField this 'f_matrix) (slot-value (JR.lexicalField this 'f_imageModifierUtil) 'f_paint))
        (jm_swap_0 this))))

    
(unless (fboundp 'jm_setFrame_1) (cl-defgeneric jm_setFrame_1 (this p1)))
(cl-defmethod jm_setFrame_1 ((this AllBinaryNoFlickerAndroidImageRotationAnimation) l_index)
  (let (l_currentFrame l_newFrame)
    (cl-block jreturn
        (setf l_currentFrame (jm_getIndex_0 (JR.lexicalField this 'f_circularIndexUtil)))
        (jm_setIndex_1 (JR.lexicalField this 'f_circularIndexUtil) l_index)
        (setf l_newFrame (jm_getIndex_0 (JR.lexicalField this 'f_circularIndexUtil)))
        (jm_adjustAngle_1 (JR.lexicalField this 'f_angleInfo) l_newFrame)
        (jm_setRotate_3 (JR.lexicalField this 'f_matrix) (* (float (JR.i32 (- l_newFrame l_currentFrame))) (float (JR.lexicalField this 'f_increment))) (float (JR.lexicalField this 'f_halfWidth)) (float (JR.lexicalField this 'f_halfHeight)))
        (jm_updateImage_0 this))))

    
(unless (fboundp 'jm_swap_0) (cl-defgeneric jm_swap_0 (this)))
(cl-defmethod jm_swap_0 ((this AllBinaryNoFlickerAndroidImageRotationAnimation))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_imageToShow) (aref (JR.lexicalField this 'f_twoImages) (JR.lexicalField this 'f_bufferedImageIndex)))
        (if (= (JR.lexicalField this 'f_bufferedImageIndex) 0)
            (progn
            (setf (JR.lexicalField this 'f_bufferedImageIndex) 1))
            (progn
            (setf (JR.lexicalField this 'f_bufferedImageIndex) 0))))))

    
(unless (fboundp 'jm_paintXY_3) (cl-defgeneric jm_paintXY_3 (this p1 p2 p3)))
(cl-defmethod jm_paintXY_3 ((this AllBinaryNoFlickerAndroidImageRotationAnimation) l_graphics l_x l_y)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_drawImage_4 l_graphics (JR.lexicalField this 'f_imageToShow) l_x l_y (JR.lexicalField this 'f_anchor))))))
(JR.inheritStatics "AllBinaryNoFlickerAndroidImageRotationAnimation" "ImageBaseRotationAnimation")


(JR.classPackage "AllBinaryNoFlickerAndroidImageRotationAnimation" "org.allbinary.animation.image")

