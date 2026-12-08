;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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
;;;; package org.allbinary.image

(defclass AnimationFactoryImageScaleUtil (JObject)
  ((f_imageScaleUtil :initform nil)))

(defvar AnimationFactoryImageScaleUtil.jcell_instance :jnone)
(defun AnimationFactoryImageScaleUtil.jstatic_instance ()
  (when (eq AnimationFactoryImageScaleUtil.jcell_instance :jnone) (setq AnimationFactoryImageScaleUtil.jcell_instance nil) (setq AnimationFactoryImageScaleUtil.jcell_instance (AnimationFactoryImageScaleUtil.jnew_0)))
  AnimationFactoryImageScaleUtil.jcell_instance)
(defun AnimationFactoryImageScaleUtil.jset_instance (value) (setq AnimationFactoryImageScaleUtil.jcell_instance value))
(gv-define-simple-setter AnimationFactoryImageScaleUtil.jstatic_instance AnimationFactoryImageScaleUtil.jset_instance)

(defun AnimationFactoryImageScaleUtil.jnew_0 ()
  (let ((this (make-instance 'AnimationFactoryImageScaleUtil)))
    (AnimationFactoryImageScaleUtil.jinit_0 this)
    this))

(defun AnimationFactoryImageScaleUtil.jinit_0 (this)
    (setf (slot-value this 'f_imageScaleUtil) (ImageJ2MEScaleUtil.jm_getInstance_0))
  this)

    
(defun AnimationFactoryImageScaleUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AnimationFactoryImageScaleUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_createImage_5) (cl-defgeneric jm_createImage_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_createImage_5 ((this AnimationFactoryImageScaleUtil) l_image l_width l_height l_scaleWidth l_scaleHeight)
  (let (l_scaledImage l_scaleX l_scaleY l_scaledWidth l_scaledHeight)
    (cl-block jreturn
        (setf l_scaledImage nil)
        (if (and (/= l_scaleWidth 0) (/= l_scaleHeight 0))
            (progn
            (setf l_scaleX (/ (float l_scaleWidth) (float l_width)))
            (setf l_scaleY (/ (float l_scaleHeight) (float l_height)))
            (if (or (and (= l_scaleX 1.0) (= l_scaleY 1.0)) (or (= l_scaleX 0.0) (= l_scaleY 0.0)))
                (progn
                (setf l_scaledImage l_image))
                (progn
                (setf l_scaledWidth (JR.i32 (* l_scaleX (float l_width))))
                (setf l_scaledHeight (JR.i32 (* l_scaleY (float l_height))))
                (setf l_scaledImage (jm_scale_3 (JR.lexicalField this 'f_imageScaleUtil) l_image l_scaledWidth l_scaledHeight)))))
            (progn
            (setf l_scaledImage l_image)))
        (cl-return-from jreturn l_scaledImage))))

    
(unless (fboundp 'jm_processAdjust_1) (cl-defgeneric jm_processAdjust_1 (this p1)))
(cl-defmethod jm_processAdjust_1 ((this AnimationFactoryImageScaleUtil) l_baseImageAnimationFactory)
  (let (l_scaleProperties l_animationFactoryInitializationVisitor l_scaleX l_scaleY)
    (cl-block jreturn
        (setf l_scaleProperties (jm_getScalePropertiesP_0 l_baseImageAnimationFactory))
        (if (and (/= (slot-value l_scaleProperties 'f_scaleWidth) 0) (/= (slot-value l_scaleProperties 'f_scaleHeight) 0))
            (progn
            (setf l_animationFactoryInitializationVisitor (jm_getAnimationFactoryInitializationVisitorP_0 l_baseImageAnimationFactory))
            (setf l_scaleX (/ (float (slot-value l_scaleProperties 'f_scaleWidth)) (float (slot-value l_animationFactoryInitializationVisitor 'f_width))))
            (setf l_scaleY (/ (float (slot-value l_scaleProperties 'f_scaleHeight)) (float (slot-value l_animationFactoryInitializationVisitor 'f_height))))
            (if (or (and (= l_scaleX 1.0) (= l_scaleY 1.0)) (or (= l_scaleX 0.0) (= l_scaleY 0.0)))
                (progn
                nil)
                (progn
                (setf (slot-value l_animationFactoryInitializationVisitor 'f_dx) (JR.i32 (* (float (slot-value l_animationFactoryInitializationVisitor 'f_originalDx)) l_scaleX)))
                (setf (slot-value l_animationFactoryInitializationVisitor 'f_dy) (JR.i32 (* (float (slot-value l_animationFactoryInitializationVisitor 'f_originalDy)) l_scaleY))))))
            (progn
            nil)))))


(JR.classPackage "AnimationFactoryImageScaleUtil" "org.allbinary.image")

