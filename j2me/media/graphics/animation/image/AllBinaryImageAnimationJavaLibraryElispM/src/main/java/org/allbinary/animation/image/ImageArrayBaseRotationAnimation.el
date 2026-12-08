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

(defclass ImageArrayBaseRotationAnimation (RotationAnimation)
  ((f_imageModifierUtil :initform nil)
   (f_originalImageArray :initform nil)
   (f_imageArray :initform nil)
   (f_currentImage :initform nil)
   (f_totalFrames :initform 0)
   (f_anchor :initform 0)))

    
(defun ImageArrayBaseRotationAnimation.jnew_3 (l_originalImageArray l_angleInfo l_animationBehavior)
  (let ((this (make-instance 'ImageArrayBaseRotationAnimation)))
    (ImageArrayBaseRotationAnimation.jinit_3 this l_originalImageArray l_angleInfo l_animationBehavior)
    this))

(defun ImageArrayBaseRotationAnimation.jinit_3 (this l_originalImageArray l_angleInfo l_animationBehavior)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "RotationAnimation" 3 this l_angleInfo (CircularIndexUtil.jm_createInstance_1 (JR.idiv 360 (JR.i32 (jm_getAngleIncrement_0 (jm_getAngleIncrementInfo_0 l_angleInfo))))) l_animationBehavior)
    (setf (slot-value this 'f_imageModifierUtil) (ImageModifierUtil.jm_getInstanceOrCreate_0))
    
    (setf (slot-value this 'f_imageArray) (NullImage.jstatic_NULL_IMAGE_ARRAY))
    
    
    (setf (slot-value this 'f_anchor) (Anchor.jstatic_TOP_LEFT)) nil)
        (setf (JR.lexicalField this 'f_originalImageArray) l_originalImageArray)
        (jm_setImageArray_1 this (jm_getImageArray_1 (JR.lexicalField this 'f_imageModifierUtil) l_originalImageArray))
        (setf (JR.lexicalField this 'f_currentImage) (aref (JR.lexicalField this 'f_imageArray) (jm_getIndex_0 (JR.lexicalField this 'f_circularIndexUtil))))))
  this)

    
(unless (fboundp 'jm_getAnimationSize_0) (cl-defgeneric jm_getAnimationSize_0 (this)))
(cl-defmethod jm_getAnimationSize_0 ((this ImageArrayBaseRotationAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getSize_0 this)))))

    
(unless (fboundp 'jm_setAlpha_1) (cl-defgeneric jm_setAlpha_1 (this p1)))
(cl-defmethod jm_setAlpha_1 ((this ImageArrayBaseRotationAnimation) l_alpha)
  (let (l_index)
    (cl-block jreturn
        (if (not (eq (JR.lexicalField this 'f_alphaP) l_alpha))
            (progn
            (JR.superCall (quote RotationAnimation) (function jm_setAlpha_1) this l_alpha)
            (jm_reset_0 (JR.lexicalField this 'f_imageModifierUtil))
            (setf l_index (jm_getIndex_0 (JR.lexicalField this 'f_circularIndexUtil)))
            (jm_setAlpha_4 (JR.lexicalField this 'f_imageModifierUtil) (aref (JR.lexicalField this 'f_originalImageArray) l_index) (aref (JR.lexicalField this 'f_imageArray) l_index) l_index (JR.lexicalField this 'f_alphaP)))))))

    
(unless (fboundp 'jm_nextRotation_0) (cl-defgeneric jm_nextRotation_0 (this)))
(cl-defmethod jm_nextRotation_0 ((this ImageArrayBaseRotationAnimation))
  (let (l_index)
    (cl-block jreturn
        (JR.superCall (quote RotationAnimation) (function jm_nextRotation_0) this)
        (setf l_index (jm_getIndex_0 (JR.lexicalField this 'f_circularIndexUtil)))
        (jm_setAlpha_4 (JR.lexicalField this 'f_imageModifierUtil) (aref (JR.lexicalField this 'f_originalImageArray) l_index) (aref (JR.lexicalField this 'f_imageArray) l_index) l_index (JR.lexicalField this 'f_alphaP))
        (setf (JR.lexicalField this 'f_currentImage) (aref (JR.lexicalField this 'f_imageArray) l_index)))))

    
(unless (fboundp 'jm_previousRotation_0) (cl-defgeneric jm_previousRotation_0 (this)))
(cl-defmethod jm_previousRotation_0 ((this ImageArrayBaseRotationAnimation))
  (let (l_index)
    (cl-block jreturn
        (JR.superCall (quote RotationAnimation) (function jm_previousRotation_0) this)
        (setf l_index (jm_getIndex_0 (JR.lexicalField this 'f_circularIndexUtil)))
        (jm_setAlpha_4 (JR.lexicalField this 'f_imageModifierUtil) (aref (JR.lexicalField this 'f_originalImageArray) l_index) (aref (JR.lexicalField this 'f_imageArray) l_index) l_index (JR.lexicalField this 'f_alphaP))
        (setf (JR.lexicalField this 'f_currentImage) (aref (JR.lexicalField this 'f_imageArray) l_index)))))

    
(unless (fboundp 'jm_setFrame_1) (cl-defgeneric jm_setFrame_1 (this p1)))
(cl-defmethod jm_setFrame_1 ((this ImageArrayBaseRotationAnimation) l_index2)
  (let (l_index)
    (cl-block jreturn
        (JR.superCall (quote RotationAnimation) (function jm_setFrame_1) this l_index2)
        (setf l_index (jm_getIndex_0 (JR.lexicalField this 'f_circularIndexUtil)))
        (jm_setAlpha_4 (JR.lexicalField this 'f_imageModifierUtil) (aref (JR.lexicalField this 'f_originalImageArray) l_index) (aref (JR.lexicalField this 'f_imageArray) l_index) l_index (JR.lexicalField this 'f_alphaP))
        (setf (JR.lexicalField this 'f_currentImage) (aref (JR.lexicalField this 'f_imageArray) l_index)))))

    
(unless (fboundp 'jm_setSequence_1) (cl-defgeneric jm_setSequence_1 (this p1)))
(cl-defmethod jm_setSequence_1 ((this ImageArrayBaseRotationAnimation) l_sequence)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getSequence_0) (cl-defgeneric jm_getSequence_0 (this)))
(cl-defmethod jm_getSequence_0 ((this ImageArrayBaseRotationAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (PrimitiveIntUtil.jm_getArrayInstance_0)))))

    
(unless (fboundp 'jm_setImageArray_1) (cl-defgeneric jm_setImageArray_1 (this p1)))
(cl-defmethod jm_setImageArray_1 ((this ImageArrayBaseRotationAnimation) l_imageArray)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_imageArray) l_imageArray)
        (setf (JR.lexicalField this 'f_totalFrames) (length l_imageArray))
        (setf (JR.lexicalField this 'f_circularIndexUtil) (CircularIndexUtil.jm_createInstance_1 (JR.lexicalField this 'f_totalFrames))))))

    
(unless (fboundp 'jm_paintXY_3) (cl-defgeneric jm_paintXY_3 (this p1 p2 p3)))
(cl-defmethod jm_paintXY_3 ((this ImageArrayBaseRotationAnimation) l_graphics l_x l_y)
  (let ()
    (cl-block jreturn
        (jm_drawImage_4 l_graphics (JR.lexicalField this 'f_currentImage) l_x l_y (JR.lexicalField this 'f_anchor)))))

    
(unless (fboundp 'jm_close_0) (cl-defgeneric jm_close_0 (this)))
(cl-defmethod jm_close_0 ((this ImageArrayBaseRotationAnimation))
  (let (l_disposalUtil l_size2 l_index l_size)
    (cl-block jreturn
        (setf l_disposalUtil (DisposalUtil.jm_getInstance_0))
        (setf l_size2 (length (JR.lexicalField this 'f_imageArray)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size2)
                (cl-block jcontinue
            (jm_disposeImage_1 l_disposalUtil (aref (JR.lexicalField this 'f_imageArray) l_index)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (setf l_size (length (JR.lexicalField this 'f_originalImageArray)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (jm_disposeImage_1 l_disposalUtil (aref (JR.lexicalField this 'f_originalImageArray) l_index)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (jm_disposeImage_1 l_disposalUtil (JR.lexicalField this 'f_currentImage)))))

    
(unless (fboundp 'jm_finalize_0) (cl-defgeneric jm_finalize_0 (this)))
(cl-defmethod jm_finalize_0 ((this ImageArrayBaseRotationAnimation))
  (let (l_disposalUtil l_size2 l_index l_size)
    (cl-block jreturn
        (setf l_disposalUtil (DisposalUtil.jm_getInstance_0))
        (setf l_size2 (length (JR.lexicalField this 'f_imageArray)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size2)
                (cl-block jcontinue
            (jm_disposeImage_1 l_disposalUtil (aref (JR.lexicalField this 'f_imageArray) l_index)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (setf l_size (length (JR.lexicalField this 'f_originalImageArray)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (jm_disposeImage_1 l_disposalUtil (aref (JR.lexicalField this 'f_originalImageArray) l_index)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (jm_disposeImage_1 l_disposalUtil (JR.lexicalField this 'f_currentImage)))))
(JR.inheritStatics "ImageArrayBaseRotationAnimation" "RotationAnimation")


(JR.classPackage "ImageArrayBaseRotationAnimation" "org.allbinary.animation.image")

