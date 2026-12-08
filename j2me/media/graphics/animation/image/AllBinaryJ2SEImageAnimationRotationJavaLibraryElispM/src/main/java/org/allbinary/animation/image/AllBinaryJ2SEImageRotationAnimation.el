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

(defclass AllBinaryJ2SEImageRotationAnimation (ImageBaseRotationAnimation)
  ((f_imageRotationUtil :initform nil)
   (f_imageModifierUtil :initform nil)
   (f_realOriginalImage :initform nil)
   (f_originalImageArray :initform nil)
   (f_twoImages :initform nil)
   (f_imageToShow :initform nil)
   (f_bufferedImageIndex :initform 0)
   (f_lastScaleX :initform 0.0)
   (f_lastScaleY :initform 0.0)
   (f_scaleX :initform 0.0)
   (f_scaleY :initform 0.0)
   (f_maxScaleX :initform 0.0)
   (f_maxScaleY :initform 0.0)
   (f_alphaProcessor :initform nil)
   (f_setColorProcessor :initform nil)
   (f_changeColorProcessor :initform nil)
   (f_scaleProcessor :initform nil)))

    
(defun AllBinaryJ2SEImageRotationAnimation.jnew_5 (l_originalImage l_image l_angleInfo l_totalAngle l_animationBehavior)
  (let ((this (make-instance 'AllBinaryJ2SEImageRotationAnimation)))
    (AllBinaryJ2SEImageRotationAnimation.jinit_5 this l_originalImage l_image l_angleInfo l_totalAngle l_animationBehavior)
    this))

(defun AllBinaryJ2SEImageRotationAnimation.jinit_5 (this l_originalImage l_image l_angleInfo l_totalAngle l_animationBehavior)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "ImageBaseRotationAnimation" 4 this l_image l_angleInfo l_totalAngle l_animationBehavior)
    (setf (slot-value this 'f_imageRotationUtil) (ImageRotationUtil.jm_getInstance_0))
    (setf (slot-value this 'f_imageModifierUtil) (ImageModifierUtil.jm_getInstanceOrCreate_0))
    
    (setf (slot-value this 'f_originalImageArray) (JR.newArray nil 1))
    (setf (slot-value this 'f_twoImages) (JR.newArray nil 2))
    
    
    (setf (slot-value this 'f_lastScaleX) 1.0)
    (setf (slot-value this 'f_lastScaleY) 1.0)
    (setf (slot-value this 'f_scaleX) 1.0)
    (setf (slot-value this 'f_scaleY) 1.0)
    
    
    (setf (slot-value this 'f_alphaProcessor) (ModifierBaseProcessor.jm_getInstance_0))
    (setf (slot-value this 'f_setColorProcessor) (ModifierBaseProcessor.jm_getInstance_0))
    (setf (slot-value this 'f_changeColorProcessor) (ModifierBaseProcessor.jm_getInstance_0))
    (setf (slot-value this 'f_scaleProcessor) (ScaleProcessor.jm_getInstance_0)) nil)
        (setf (JR.lexicalField this 'f_realOriginalImage) l_originalImage)
        (setf (aref (JR.lexicalField this 'f_originalImageArray) 0) l_originalImage)
        (setf (JR.lexicalField this 'f_imageToShow) l_image)
        (setf (aref (JR.lexicalField this 'f_twoImages) 0) l_image)
        (setf (aref (JR.lexicalField this 'f_twoImages) 1) (jm_createImageForRotation_1 (ImageCopyUtil.jm_getInstance_0) l_image))))
  this)

    
(unless (fboundp 'jm_setBasicColorP_1) (cl-defgeneric jm_setBasicColorP_1 (this p1)))
(cl-defmethod jm_setBasicColorP_1 ((this AllBinaryJ2SEImageRotationAnimation) l_basicColor)
  (let (l_changed)
    (cl-block jreturn
        (setf l_changed nil)
        (if (or (null (jm_getBasicColorP_0 this)) (/= (jm_intValue_0 (jm_getBasicColorP_0 this)) (jm_intValue_0 l_basicColor)))
            (progn
            (setf l_changed t)))
        (JR.superCall (quote ImageBaseRotationAnimation) (function jm_setBasicColorP_1) this l_basicColor)
        (if l_changed
            (progn
            (setf (JR.lexicalField this 'f_setColorProcessor) (SetColorProcessor.jm_getInstance_0))
            (jm_updateImage_0 this))))))

    
(unless (fboundp 'jm_changeBasicColor_1) (cl-defgeneric jm_changeBasicColor_1 (this p1)))
(cl-defmethod jm_changeBasicColor_1 ((this AllBinaryJ2SEImageRotationAnimation) l_basicColor)
  (let (l_changed)
    (cl-block jreturn
        (setf l_changed nil)
        (if (or (null (jm_getChangeBasicColor_0 this)) (/= (jm_intValue_0 (jm_getChangeBasicColor_0 this)) (jm_intValue_0 l_basicColor)))
            (progn
            (setf l_changed t)))
        (JR.superCall (quote ImageBaseRotationAnimation) (function jm_changeBasicColor_1) this l_basicColor)
        (if l_changed
            (progn
            (setf (JR.lexicalField this 'f_changeColorProcessor) (ChangeColorProcessor.jm_getInstance_0))
            (jm_updateImage_0 this))))))

    
(unless (fboundp 'jm_setAlpha_1) (cl-defgeneric jm_setAlpha_1 (this p1)))
(cl-defmethod jm_setAlpha_1 ((this AllBinaryJ2SEImageRotationAnimation) l_alpha)
  (let (l_changed)
    (cl-block jreturn
        (setf l_changed nil)
        (if (not (eq (JR.lexicalField this 'f_alphaP) l_alpha))
            (progn
            (setf l_changed t)))
        (JR.superCall (quote ImageBaseRotationAnimation) (function jm_setAlpha_1) this l_alpha)
        (if l_changed
            (progn
            (setf (JR.lexicalField this 'f_alphaProcessor) (AlphaProcessor.jm_getInstance_0))
            (jm_updateImage_0 this))))))

    
(unless (fboundp 'jm_setScale_2) (cl-defgeneric jm_setScale_2 (this p1 p2)))
(cl-defmethod jm_setScale_2 ((this AllBinaryJ2SEImageRotationAnimation) l_scaleX l_scaleY)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_scaleX) l_scaleX)
        (setf (JR.lexicalField this 'f_scaleY) l_scaleY)
        (if (or (/= (JR.lexicalField this 'f_scaleX) (JR.lexicalField this 'f_lastScaleX)) (/= (JR.lexicalField this 'f_scaleY) (JR.lexicalField this 'f_lastScaleY)))
            (progn
            (jm_update_8 (JR.lexicalField this 'f_scaleProcessor) (JR.lexicalField this 'f_realOriginalImage) (JR.lexicalField this 'f_originalImageArray) (JR.lexicalField this 'f_twoImages) (JR.lexicalField this 'f_bufferedImageIndex) (JR.lexicalField this 'f_scaleX) (JR.lexicalField this 'f_scaleY) (JR.lexicalField this 'f_maxScaleX) (JR.lexicalField this 'f_maxScaleY))
            (jm_updateImage_0 this)))
        (setf (JR.lexicalField this 'f_lastScaleX) (JR.lexicalField this 'f_scaleX))
        (setf (JR.lexicalField this 'f_lastScaleY) (JR.lexicalField this 'f_scaleY)))))

    
(unless (fboundp 'jm_setMaxScale_2) (cl-defgeneric jm_setMaxScale_2 (this p1 p2)))
(cl-defmethod jm_setMaxScale_2 ((this AllBinaryJ2SEImageRotationAnimation) l_maxScaleX l_maxScaleY)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_maxScaleX) l_maxScaleX)
        (setf (JR.lexicalField this 'f_maxScaleY) l_maxScaleY)
        (jm_update_8 (JR.lexicalField this 'f_scaleProcessor) (JR.lexicalField this 'f_realOriginalImage) (JR.lexicalField this 'f_originalImageArray) (JR.lexicalField this 'f_twoImages) (JR.lexicalField this 'f_bufferedImageIndex) (JR.lexicalField this 'f_scaleX) (JR.lexicalField this 'f_scaleY) (JR.lexicalField this 'f_maxScaleX) (JR.lexicalField this 'f_maxScaleY))
        (jm_updateImage_0 this))))

    
(unless (fboundp 'jm_nextRotation_0) (cl-defgeneric jm_nextRotation_0 (this)))
(cl-defmethod jm_nextRotation_0 ((this AllBinaryJ2SEImageRotationAnimation))
  (let ()
    (cl-block jreturn
        (JR.superCall (quote ImageBaseRotationAnimation) (function jm_nextRotation_0) this)
        (jm_updateImage_0 this))))

    
(unless (fboundp 'jm_previousRotation_0) (cl-defgeneric jm_previousRotation_0 (this)))
(cl-defmethod jm_previousRotation_0 ((this AllBinaryJ2SEImageRotationAnimation))
  (let ()
    (cl-block jreturn
        (JR.superCall (quote ImageBaseRotationAnimation) (function jm_previousRotation_0) this)
        (jm_updateImage_0 this))))

    
(unless (fboundp 'jm_updateImage_0) (cl-defgeneric jm_updateImage_0 (this)))
(cl-defmethod jm_updateImage_0 ((this AllBinaryJ2SEImageRotationAnimation))
  (let ()
    (cl-block jreturn
        (jm_rotateImage_3 (JR.lexicalField this 'f_imageRotationUtil) (aref (JR.lexicalField this 'f_originalImageArray) 0) (aref (JR.lexicalField this 'f_twoImages) (JR.lexicalField this 'f_bufferedImageIndex)) (JR.i32 (+ (JR.i32 (jm_getAngle_0 (JR.lexicalField this 'f_angleInfo))) 90)))
        (jm_updateAlpha_5 (JR.lexicalField this 'f_alphaProcessor) (JR.lexicalField this 'f_imageModifierUtil) (NullImage.jstatic_NULL_IMAGE) (aref (JR.lexicalField this 'f_twoImages) (JR.lexicalField this 'f_bufferedImageIndex)) 0 (JR.lexicalField this 'f_alphaP))
        (jm_updateColor_5 (JR.lexicalField this 'f_setColorProcessor) (JR.lexicalField this 'f_imageModifierUtil) (NullImage.jstatic_NULL_IMAGE) (aref (JR.lexicalField this 'f_twoImages) (JR.lexicalField this 'f_bufferedImageIndex)) 0 (JR.lexicalField this 'f_basicColor))
        (jm_updateColor_5 (JR.lexicalField this 'f_changeColorProcessor) (JR.lexicalField this 'f_imageModifierUtil) (NullImage.jstatic_NULL_IMAGE) (aref (JR.lexicalField this 'f_twoImages) (JR.lexicalField this 'f_bufferedImageIndex)) 0 (JR.lexicalField this 'f_changeBasicColorP))
        (jm_swap_0 this))))

    
(unless (fboundp 'jm_setFrame_1) (cl-defgeneric jm_setFrame_1 (this p1)))
(cl-defmethod jm_setFrame_1 ((this AllBinaryJ2SEImageRotationAnimation) l_index)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote ImageBaseRotationAnimation) (function jm_setFrame_1) this l_index)
        (jm_updateImage_0 this))))

    
(unless (fboundp 'jm_swap_0) (cl-defgeneric jm_swap_0 (this)))
(cl-defmethod jm_swap_0 ((this AllBinaryJ2SEImageRotationAnimation))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_imageToShow) (aref (JR.lexicalField this 'f_twoImages) (JR.lexicalField this 'f_bufferedImageIndex)))
        (if (= (JR.lexicalField this 'f_bufferedImageIndex) 0)
            (progn
            (setf (JR.lexicalField this 'f_bufferedImageIndex) 1))
            (progn
            (setf (JR.lexicalField this 'f_bufferedImageIndex) 0))))))

    
(unless (fboundp 'jm_paintXY_3) (cl-defgeneric jm_paintXY_3 (this p1 p2 p3)))
(cl-defmethod jm_paintXY_3 ((this AllBinaryJ2SEImageRotationAnimation) l_graphics l_x l_y)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_drawImage_4 l_graphics (JR.lexicalField this 'f_imageToShow) l_x l_y (JR.lexicalField this 'f_anchor))))))

    
(unless (fboundp 'jm_close_0) (cl-defgeneric jm_close_0 (this)))
(cl-defmethod jm_close_0 ((this AllBinaryJ2SEImageRotationAnimation))
  (let (l_disposalUtil l_size2 l_index l_size)
    (cl-block jreturn
        (JR.superCall (quote ImageBaseRotationAnimation) (function jm_close_0) this)
        (setf l_disposalUtil (DisposalUtil.jm_getInstance_0))
        (setf l_size2 (length (JR.lexicalField this 'f_twoImages)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size2)
                (cl-block jcontinue
            (jm_disposeImage_1 l_disposalUtil (aref (JR.lexicalField this 'f_twoImages) l_index)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (setf l_size (length (JR.lexicalField this 'f_originalImageArray)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (jm_disposeImage_1 l_disposalUtil (aref (JR.lexicalField this 'f_originalImageArray) l_index)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (jm_disposeImage_1 l_disposalUtil (JR.lexicalField this 'f_realOriginalImage))
        (jm_disposeImage_1 l_disposalUtil (JR.lexicalField this 'f_imageToShow)))))

    
(unless (fboundp 'jm_finalize_0) (cl-defgeneric jm_finalize_0 (this)))
(cl-defmethod jm_finalize_0 ((this AllBinaryJ2SEImageRotationAnimation))
  (let (l_disposalUtil l_size2 l_index l_size)
    (cl-block jreturn
        (JR.superCall (quote ImageBaseRotationAnimation) (function jm_finalize_0) this)
        (setf l_disposalUtil (DisposalUtil.jm_getInstance_0))
        (setf l_size2 (length (JR.lexicalField this 'f_twoImages)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size2)
                (cl-block jcontinue
            (jm_disposeImage_1 l_disposalUtil (aref (JR.lexicalField this 'f_twoImages) l_index)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (setf l_size (length (JR.lexicalField this 'f_originalImageArray)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (jm_disposeImage_1 l_disposalUtil (aref (JR.lexicalField this 'f_originalImageArray) l_index)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (jm_disposeImage_1 l_disposalUtil (JR.lexicalField this 'f_realOriginalImage))
        (jm_disposeImage_1 l_disposalUtil (JR.lexicalField this 'f_imageToShow)))))
(JR.inheritStatics "AllBinaryJ2SEImageRotationAnimation" "ImageBaseRotationAnimation")


(JR.classPackage "AllBinaryJ2SEImageRotationAnimation" "org.allbinary.animation.image")

