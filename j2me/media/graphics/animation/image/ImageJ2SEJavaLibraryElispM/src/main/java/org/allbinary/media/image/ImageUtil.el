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

(defclass ImageUtil (JObject)
  ((f_commonStrings :initform nil)
   (f_commonSeps :initform nil)
   (f_IIOIMAGE_POOL_NAME :initform nil)
   (f_CREATE_BUFFERED_IMAGE :initform nil)))

(defvar ImageUtil.jcell_instance :jnone)
(defun ImageUtil.jstatic_instance ()
  (when (eq ImageUtil.jcell_instance :jnone) (setq ImageUtil.jcell_instance nil) (setq ImageUtil.jcell_instance (ImageUtil.jnew_0)))
  ImageUtil.jcell_instance)
(defun ImageUtil.jset_instance (value) (setq ImageUtil.jcell_instance value))
(gv-define-simple-setter ImageUtil.jstatic_instance ImageUtil.jset_instance)

    
(defun ImageUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ImageUtil.jstatic_instance)))))

    
(defun ImageUtil.jnew_0 ()
  (let ((this (make-instance 'ImageUtil)))
    (ImageUtil.jinit_0 this)
    this))

(defun ImageUtil.jinit_0 (this)
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_commonSeps) (CommonSeps.jm_getInstance_0))
    (setf (slot-value this 'f_IIOIMAGE_POOL_NAME) "IIOIMAGE_POOL_NAME")
    (setf (slot-value this 'f_CREATE_BUFFERED_IMAGE) "createBufferedImage")
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getDefaultConfiguration_0) (cl-defgeneric jm_getDefaultConfiguration_0 (this)))
(cl-defmethod jm_getDefaultConfiguration_0 ((this ImageUtil))
  (let (l_ge l_gd)
    (cl-block jreturn
        (setf l_ge (GraphicsEnvironment.jm_getLocalGraphicsEnvironment_0))
        (setf l_gd (jm_getDefaultScreenDevice_0 l_ge))
        (cl-return-from jreturn (jm_getDefaultConfiguration_0 l_gd)))))

    
(unless (fboundp 'jm_create_2) (cl-defgeneric jm_create_2 (this p1 p2)))
(cl-defmethod jm_create_2 ((this ImageUtil) l_width l_height)
  (let (l_graphicsConfiguration)
    (cl-block jreturn
        (setf l_graphicsConfiguration (jm_getDefaultConfiguration_0 this))
        (cl-return-from jreturn (jm_createCompatibleImage_3 l_graphicsConfiguration l_width l_height (Transparency.jstatic_TRANSLUCENT))))))

    
(unless (fboundp 'jm_createBufferedImageForResize_3) (cl-defgeneric jm_createBufferedImageForResize_3 (this p1 p2 p3)))
(cl-defmethod jm_createBufferedImageForResize_3 ((this ImageUtil) l_bufferedImageArray l_percent l_scale)
  (let (l_size l_scaledBufferedImageArray l_bufferedImage l_newWidth l_newHeight l_index)
    (cl-block jreturn
        (setf l_size (length l_bufferedImageArray))
        (setf l_scaledBufferedImageArray (JR.newArray nil l_size))
        (setf l_bufferedImage nil)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_bufferedImage (aref l_bufferedImageArray l_index))
            (setf l_newWidth (JR.idiv (JR.i32 (* (jm_getWidth_0 l_bufferedImage) l_percent)) 100))
            (setf l_newHeight (JR.idiv (JR.i32 (* (jm_getHeight_0 l_bufferedImage) l_percent)) 100))
            (setf (aref l_scaledBufferedImageArray l_index) (jm_createBufferedImage_4 this l_bufferedImage l_newWidth l_newHeight l_scale)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_scaledBufferedImageArray))))

    
(unless (fboundp 'jm_createBufferedImage2_3) (cl-defgeneric jm_createBufferedImage2_3 (this p1 p2 p3)))
(cl-defmethod jm_createBufferedImage2_3 ((this ImageUtil) l_bufferedImageArray l_percent l_scale)
  (let (l_size l_scaledBufferedImageArray l_bufferedImage l_newWidth l_newHeight l_index)
    (cl-block jreturn
        (setf l_size (length l_bufferedImageArray))
        (setf l_scaledBufferedImageArray (JR.newArray nil l_size))
        (setf l_bufferedImage nil)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_bufferedImage (aref l_bufferedImageArray l_index))
            (setf l_newWidth (JR.i32 (* (float (jm_getWidth_0 l_bufferedImage)) l_percent)))
            (setf l_newHeight (JR.i32 (* (float (jm_getHeight_0 l_bufferedImage)) l_percent)))
            (setf (aref l_scaledBufferedImageArray l_index) (jm_createBufferedImage_4 this l_bufferedImage l_newWidth l_newHeight l_scale)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_scaledBufferedImageArray))))

    
(unless (fboundp 'jm_createBufferedImage3_4) (cl-defgeneric jm_createBufferedImage3_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_createBufferedImage3_4 ((this ImageUtil) l_bufferedImageArray l_width l_height l_scale)
  (let (l_size l_scaledBufferedImageArray l_index)
    (cl-block jreturn
        (setf l_size (length l_bufferedImageArray))
        (setf l_scaledBufferedImageArray (JR.newArray nil l_size))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf (aref l_scaledBufferedImageArray l_index) (jm_createBufferedImage_4 this (aref l_bufferedImageArray l_index) l_width l_height l_scale)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_scaledBufferedImageArray))))

    
(unless (fboundp 'jm_createBufferedImageForSave_3) (cl-defgeneric jm_createBufferedImageForSave_3 (this p1 p2 p3)))
(cl-defmethod jm_createBufferedImageForSave_3 ((this ImageUtil) l_bufferedImage l_newWidth l_newHeight)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_createBufferedImage_4 this l_bufferedImage l_newWidth l_newHeight t)))))

    
(unless (fboundp 'jm_createBufferedImage_4) (cl-defgeneric jm_createBufferedImage_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_createBufferedImage_4 ((this ImageUtil) l_bufferedImage l_newWidth l_newHeight l_scale)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_createBufferedImageAllowTranslate_5 this l_bufferedImage l_newWidth l_newHeight l_scale nil)))))

    
(unless (fboundp 'jm_createBufferedImageAllowTranslate_5) (cl-defgeneric jm_createBufferedImageAllowTranslate_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_createBufferedImageAllowTranslate_5 ((this ImageUtil) l_bufferedImage l_newWidth l_newHeight l_scale l_allowTranslate)
  (let (l_width l_height l_d_newWidth l_d_newHeight l_widthRatio l_heightRatio l_ratioX l_ratioY l_affineTransform l_dx l_dy l_newBufferedImage l_graphics)
    (cl-block jreturn
        (setf l_width (float (jm_getWidth_0 l_bufferedImage)))
        (setf l_height (float (jm_getHeight_0 l_bufferedImage)))
        (setf l_d_newWidth (float l_newWidth))
        (setf l_d_newHeight (float l_newHeight))
        (setf l_widthRatio (/ l_d_newWidth l_width))
        (setf l_heightRatio (/ l_d_newHeight l_height))
        (setf l_ratioX 1.0)
        (setf l_ratioY 1.0)
        (if l_scale
            (progn
            (setf l_ratioX l_widthRatio)
            (setf l_ratioY l_heightRatio)))
        (setf l_affineTransform (AffineTransform.jm_getScaleInstance_2 l_ratioX l_ratioY))
        (if (and (not l_scale) l_allowTranslate)
            (progn
            (setf l_dx (/ (- (float l_newWidth) l_width) 2.0))
            (setf l_dy (/ (- (float l_newHeight) l_height) 2.0))
            (jm_translate_2 l_affineTransform l_dx l_dy)))
        (setf l_newBufferedImage (BufferedImage.jnew_3 l_newWidth l_newHeight (BufferedImage.jstatic_TYPE_INT_ARGB_PRE)))
        (setf l_graphics (jm_createGraphics_0 l_newBufferedImage))
        (jm_drawRenderedImage_2 l_graphics l_bufferedImage l_affineTransform)
        (cl-return-from jreturn l_newBufferedImage))))

    
(unless (fboundp 'jm_createBufferedImageWithLargerCanvas_3) (cl-defgeneric jm_createBufferedImageWithLargerCanvas_3 (this p1 p2 p3)))
(cl-defmethod jm_createBufferedImageWithLargerCanvas_3 ((this ImageUtil) l_bufferedImage l_newWidth l_newHeight)
  (let (l_width l_height l_d_newWidth l_d_newHeight l_widthRatio l_heightRatio l_dx2 l_dy2 l_dx l_dy l_dx4 l_dy4 l_newBufferedImage l_graphics)
    (cl-block jreturn
        (setf l_width (float (jm_getWidth_0 l_bufferedImage)))
        (setf l_height (float (jm_getHeight_0 l_bufferedImage)))
        (setf l_d_newWidth (float l_newWidth))
        (setf l_d_newHeight (float l_newHeight))
        (setf l_widthRatio (/ l_d_newWidth l_width))
        (setf l_heightRatio (/ l_d_newHeight l_height))
        (setf l_dx2 (JR.i32 (- (float l_newWidth) l_width)))
        (setf l_dy2 (JR.i32 (- (float l_newHeight) l_height)))
        (setf l_dx (JR.idiv l_dx2 2))
        (setf l_dy (JR.idiv l_dy2 2))
        (setf l_dx4 (JR.idiv l_dx2 4))
        (setf l_dy4 (JR.idiv l_dy2 4))
        (setf l_newBufferedImage (BufferedImage.jnew_3 l_newWidth l_newHeight (BufferedImage.jstatic_TYPE_INT_ARGB_PRE)))
        (setf l_graphics (jm_createGraphics_0 l_newBufferedImage))
        (jm_drawImage_4 l_graphics l_bufferedImage l_dx4 l_dy4 nil)
        (cl-return-from jreturn l_newBufferedImage))))

    
(unless (fboundp 'jm_convertToBufferedImage_1) (cl-defgeneric jm_convertToBufferedImage_1 (this p1)))
(cl-defmethod jm_convertToBufferedImage_1 ((this ImageUtil) l_toolkitImage)
  (let (l_bufferedImage l_g2d)
    (cl-block jreturn
        (if (null l_toolkitImage)
            (progn
            (cl-return-from jreturn nil)))
        (setf l_bufferedImage (BufferedImage.jnew_3 (jm_getWidth_1 l_toolkitImage nil) (jm_getHeight_1 l_toolkitImage nil) (BufferedImage.jstatic_TYPE_INT_ARGB)))
        (setf l_g2d (jm_createGraphics_0 l_bufferedImage))
        (jm_drawImage_4 l_g2d l_toolkitImage 0 0 nil)
        (jm_dispose_0 l_g2d)
        (cl-return-from jreturn l_bufferedImage))))

    
(unless (fboundp 'jm_getBufferedImage_1) (cl-defgeneric jm_getBufferedImage_1 (this p1)))
(cl-defmethod jm_getBufferedImage_1 ((this ImageUtil) l_image)
  (let (l_bufferedImage l_j2seImage)
    (cl-block jreturn
        (setf l_bufferedImage nil)
        (if (jm_isMutable_0 l_image)
            (progn
            (setf l_j2seImage l_image)
            (setf l_bufferedImage (jm_getImage_0 l_j2seImage)))
            (progn
            (setf l_j2seImage l_image)
            (setf l_bufferedImage (jm_getImage_0 l_j2seImage))))
        (cl-return-from jreturn l_bufferedImage))))

    
(unless (fboundp 'jm_toString_1) (cl-defgeneric jm_toString_1 (this p1)))
(cl-defmethod jm_toString_1 ((this ImageUtil) l_bufferedImage)
  (let (l_commonLabels l_stringBuffer)
    (cl-block jreturn
        (setf l_commonLabels (CommonLabels.jm_getInstance_0))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer " BufferedImage -")
        (jm_append_1 l_stringBuffer (slot-value l_commonLabels 'f_WIDTH_LABEL))
        (jm_appendint_1 l_stringBuffer (jm_getWidth_0 l_bufferedImage))
        (jm_append_1 l_stringBuffer (slot-value l_commonLabels 'f_HEIGHT_LABEL))
        (jm_appendint_1 l_stringBuffer (jm_getHeight_0 l_bufferedImage))
        (jm_append_1 l_stringBuffer " Type: ")
        (jm_appendint_1 l_stringBuffer (jm_getType_0 l_bufferedImage))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))


(JR.classPackage "ImageUtil" "org.allbinary.media.image")

