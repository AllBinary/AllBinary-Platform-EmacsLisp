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
;;;; package org.allbinary.image.sprite

(defclass AnimationFactorySpriteScaleUtil (JObject)
  ((f_imageCache :initform nil)
   (f_imageScaleUtil :initform nil)
   (f_openGLUtil :initform nil)
   (f_j2seMath :initform nil)
   (f_openGLESImageExclusionUtil :initform nil)))

(defvar AnimationFactorySpriteScaleUtil.jcell_instance :jnone)
(defun AnimationFactorySpriteScaleUtil.jstatic_instance ()
  (when (eq AnimationFactorySpriteScaleUtil.jcell_instance :jnone) (setq AnimationFactorySpriteScaleUtil.jcell_instance nil) (setq AnimationFactorySpriteScaleUtil.jcell_instance (AnimationFactorySpriteScaleUtil.jnew_0)))
  AnimationFactorySpriteScaleUtil.jcell_instance)
(defun AnimationFactorySpriteScaleUtil.jset_instance (value) (setq AnimationFactorySpriteScaleUtil.jcell_instance value))
(gv-define-simple-setter AnimationFactorySpriteScaleUtil.jstatic_instance AnimationFactorySpriteScaleUtil.jset_instance)

(defun AnimationFactorySpriteScaleUtil.jnew_0 ()
  (let ((this (make-instance 'AnimationFactorySpriteScaleUtil)))
    (AnimationFactorySpriteScaleUtil.jinit_0 this)
    this))

(defun AnimationFactorySpriteScaleUtil.jinit_0 (this)
    (setf (slot-value this 'f_imageCache) (ImageCacheFactory.jm_getInstance_0))
    (setf (slot-value this 'f_imageScaleUtil) (ImageScaleUtil.jm_getInstance_0))
    (setf (slot-value this 'f_openGLUtil) (OpenGLUtil.jm_getInstance_0))
    (setf (slot-value this 'f_j2seMath) (J2SEMath.jm_getInstance_0))
    (setf (slot-value this 'f_openGLESImageExclusionUtil) (OpenGLESImageExclusionUtil.jm_getInstance_0))
  this)

    
(defun AnimationFactorySpriteScaleUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AnimationFactorySpriteScaleUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_createImage_5) (cl-defgeneric jm_createImage_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_createImage_5 ((this AnimationFactorySpriteScaleUtil) l_image l_width l_height l_scaleWidth l_scaleHeight)
  (let (l_spriteFactory l_sprite l_scaledImage l_scaleX l_scaleY l_width2 l_height2 l_multiplesOf16Width l_by16Width l_multiplesOf16Height l_by16Height)
    (cl-block jreturn
        (setf l_spriteFactory (SpriteFactory.jm_getInstance_0))
        (setf l_sprite nil)
        (setf l_scaledImage nil)
        (if (and (/= l_scaleWidth 0) (/= l_scaleHeight 0))
            (progn
            (setf l_scaleX (/ (float l_scaleWidth) (float l_width)))
            (setf l_scaleY (/ (float l_scaleHeight) (float l_height)))
            (if (or (and (= l_scaleX 1.0) (= l_scaleY 1.0)) (or (= l_scaleX 0.0) (= l_scaleY 0.0)))
                (progn
                (setf l_scaledImage (jm_addImage_1 (JR.lexicalField this 'f_openGLUtil) l_image))
                (setf l_sprite (jm_createSprite_3 l_spriteFactory l_scaledImage l_width l_height)))
                (progn
                (if (jm_isCustomScaling_1 (JR.lexicalField this 'f_openGLESImageExclusionUtil) l_image)
                    (progn
                    (setf l_width2 (jm_round_1 (JR.lexicalField this 'f_j2seMath) (- (float l_scaleWidth) 0.5)))
                    (setf l_height2 (jm_round_1 (JR.lexicalField this 'f_j2seMath) (- (float l_scaleHeight) 0.5)))
                    (setf l_multiplesOf16Width (JR.idiv l_width2 16))
                    (setf l_by16Width (JR.i32 (* l_multiplesOf16Width 16)))
                    (setf l_scaleX (/ (float l_by16Width) (float l_width)))
                    (setf l_multiplesOf16Height (JR.idiv l_height2 16))
                    (setf l_by16Height (JR.i32 (* l_multiplesOf16Height 16)))
                    (setf l_scaleY (/ (float l_by16Height) (float l_height)))
                    (if (< l_scaleWidth l_width)
                        (progn
                        (setf l_scaleX (* l_scaleX 2.35))))
                    (if (< l_scaleHeight l_height)
                        (progn
                        (setf l_scaleY (* l_scaleY 2.35))))))
                (setf l_scaledImage (jm_createImage2_7 (JR.lexicalField this 'f_imageScaleUtil) (JR.lexicalField this 'f_imageCache) l_image l_scaleX 1.0 l_scaleY 1.0 t))
                (setf l_sprite (jm_createSprite_3 l_spriteFactory l_scaledImage (JR.i32 (* (float l_width) l_scaleX)) (JR.i32 (* (float l_height) l_scaleY)))))))
            (progn
            (setf l_scaledImage (jm_addImage_1 (JR.lexicalField this 'f_openGLUtil) l_image))
            (setf l_sprite (jm_createSprite_3 l_spriteFactory l_scaledImage l_width l_height))))
        (cl-return-from jreturn l_sprite))))


(JR.classPackage "AnimationFactorySpriteScaleUtil" "org.allbinary.image.sprite")

