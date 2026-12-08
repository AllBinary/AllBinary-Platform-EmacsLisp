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
;;;; package org.allbinary.media.image

(defclass ImageCopyUtil (JObject)
  ((f_logUtil :initform nil)
   (f_imageUtil :initform nil)
   (f_imageCreationUtil :initform nil)
   (f_anchor :initform 0)))

(defvar ImageCopyUtil.jcell_instance :jnone)
(defun ImageCopyUtil.jstatic_instance ()
  (when (eq ImageCopyUtil.jcell_instance :jnone) (setq ImageCopyUtil.jcell_instance nil) (setq ImageCopyUtil.jcell_instance (ImageCopyUtil.jnew_0)))
  ImageCopyUtil.jcell_instance)
(defun ImageCopyUtil.jset_instance (value) (setq ImageCopyUtil.jcell_instance value))
(gv-define-simple-setter ImageCopyUtil.jstatic_instance ImageCopyUtil.jset_instance)

    
(defun ImageCopyUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ImageCopyUtil.jstatic_instance)))))

    
(defun ImageCopyUtil.jnew_0 ()
  (let ((this (make-instance 'ImageCopyUtil)))
    (ImageCopyUtil.jinit_0 this)
    this))

(defun ImageCopyUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_imageUtil) (ImageUtil.jm_getInstance_0))
    (setf (slot-value this 'f_imageCreationUtil) (ImageCreationUtil.jm_getInstance_0))
    (setf (slot-value this 'f_anchor) (Anchor.jstatic_TOP_LEFT))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_createImageForRotation_1) (cl-defgeneric jm_createImageForRotation_1 (this p1)))
(cl-defmethod jm_createImageForRotation_1 ((this ImageCopyUtil) l_originalImage)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_createImage_1 this l_originalImage)))))

    
(unless (fboundp 'jm_createImage_1) (cl-defgeneric jm_createImage_1 (this p1)))
(cl-defmethod jm_createImage_1 ((this ImageCopyUtil) l_originalImage)
  (let (l_image)
    (cl-block jreturn
        (setf l_image (jm_createImageWH_2 (JR.lexicalField this 'f_imageCreationUtil) (jm_getWidth_0 l_originalImage) (jm_getHeight_0 l_originalImage)))
        (if (jm_isMutable_0 l_image)
            (progn
            (jm_drawImage_4 (jm_getGraphics_0 l_image) l_originalImage 0 0 (JR.lexicalField this 'f_anchor))
            (cl-return-from jreturn l_image))
            (progn
            (JR.throw (JR.newException "Exception" "Not Mutable")))))))

    
(unless (fboundp 'jm_createImageScale_3) (cl-defgeneric jm_createImageScale_3 (this p1 p2 p3)))
(cl-defmethod jm_createImageScale_3 ((this ImageCopyUtil) l_originalImage l_canvasScale l_resize)
  (let (l_newWidth l_newHeight l_originalBufferedImage l_bufferedImage l_image)
    (cl-block jreturn
        (setf l_newWidth (JR.i32 (* (float (jm_getWidth_0 l_originalImage)) l_canvasScale)))
        (setf l_newHeight (JR.i32 (* (float (jm_getHeight_0 l_originalImage)) l_canvasScale)))
        (if l_resize
            (progn
            (if (< l_newWidth l_newHeight)
                (progn
                (setf l_newWidth l_newHeight)))
            (if (< l_newHeight l_newWidth)
                (progn
                (setf l_newHeight l_newWidth)))))
        (setf l_originalBufferedImage (jm_getBufferedImage_1 (JR.lexicalField this 'f_imageUtil) l_originalImage))
        (setf l_bufferedImage (jm_createBufferedImageWithLargerCanvas_3 (JR.lexicalField this 'f_imageUtil) l_originalBufferedImage l_newWidth l_newHeight))
        (setf l_image (J2SEImmutableImage.jnew_1 l_bufferedImage))
        (cl-return-from jreturn l_image))))


(JR.classPackage "ImageCopyUtil" "org.allbinary.media.image")

