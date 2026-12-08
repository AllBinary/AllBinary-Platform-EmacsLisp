;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.graphics

(defclass OpenGLBitmap (PlatformBitmapBase)
  ((f_image :initform nil)))

    
(defun OpenGLBitmap.jnew_1 (l_bitmap)
  (let ((this (make-instance 'OpenGLBitmap)))
    (OpenGLBitmap.jinit_1 this l_bitmap)
    this))

(defun OpenGLBitmap.jinit_1 (this l_bitmap)
  (JR.superInit "PlatformBitmapBase" 0 this)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_image) l_bitmap)))
  this)

    
(unless (fboundp 'jm_getImage_0) (cl-defgeneric jm_getImage_0 (this)))
(cl-defmethod jm_getImage_0 ((this OpenGLBitmap))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_image)))))

    
(unless (fboundp 'jm_getDepth_0) (cl-defgeneric jm_getDepth_0 (this)))
(cl-defmethod jm_getDepth_0 ((this OpenGLBitmap))
  (let (l_immutableImage l_mutableImage)
    (cl-block jreturn
        (if (jm_isMutable_0 (JR.lexicalField this 'f_image))
            (progn
            (setf l_mutableImage (JR.lexicalField this 'f_image))
            (cl-return-from jreturn (jm_getDepth_0 l_mutableImage)))
            (progn
            (setf l_immutableImage (JR.lexicalField this 'f_image))
            (cl-return-from jreturn (jm_getDepth_0 l_immutableImage)))))))

    
(unless (fboundp 'jm_getPixels_7) (cl-defgeneric jm_getPixels_7 (this p1 p2 p3 p4 p5 p6 p7)))
(cl-defmethod jm_getPixels_7 ((this OpenGLBitmap) l_pixels l_offset l_stride l_x l_y l_width l_height)
  (let (l_immutableImage l_mutableImage)
    (cl-block jreturn
        (if (jm_isMutable_0 (JR.lexicalField this 'f_image))
            (progn
            (setf l_mutableImage (JR.lexicalField this 'f_image))
            (jm_getRGB_7 l_mutableImage l_pixels l_offset l_stride l_x l_y l_width l_height))
            (progn
            (setf l_immutableImage (JR.lexicalField this 'f_image))
            (jm_getRGB_7 l_immutableImage l_pixels l_offset l_stride l_x l_y l_width l_height))))))

    
(unless (fboundp 'jm_setPixels_7) (cl-defgeneric jm_setPixels_7 (this p1 p2 p3 p4 p5 p6 p7)))
(cl-defmethod jm_setPixels_7 ((this OpenGLBitmap) l_pixels l_offset l_stride l_x l_y l_width l_height)
  (let ()
    (cl-block jreturn
        (jm_setRGB2_7 (JR.lexicalField this 'f_image) l_pixels l_offset l_height l_x l_y l_width l_height))))

    
(unless (fboundp 'jm_getWidth_0) (cl-defgeneric jm_getWidth_0 (this)))
(cl-defmethod jm_getWidth_0 ((this OpenGLBitmap))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getWidth_0 (JR.lexicalField this 'f_image))))))

    
(unless (fboundp 'jm_getHeight_0) (cl-defgeneric jm_getHeight_0 (this)))
(cl-defmethod jm_getHeight_0 ((this OpenGLBitmap))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getHeight_0 (JR.lexicalField this 'f_image))))))

    
(unless (fboundp 'jm_recycle_0) (cl-defgeneric jm_recycle_0 (this)))
(cl-defmethod jm_recycle_0 ((this OpenGLBitmap))
  (let ()
    (cl-block jreturn
        (jm_disposeImage_1 (DisposalUtil.jm_getInstance_0) (JR.lexicalField this 'f_image)))))
(JR.inheritStatics "OpenGLBitmap" "PlatformBitmapBase")


(JR.classPackage "OpenGLBitmap" "org.allbinary.graphics")

