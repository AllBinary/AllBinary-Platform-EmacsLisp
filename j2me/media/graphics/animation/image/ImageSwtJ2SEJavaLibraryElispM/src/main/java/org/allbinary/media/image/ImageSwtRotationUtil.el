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

(defclass ImageSwtRotationUtil (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_imageUtil :initform nil)
   (f_gameFeatureFactory :initform nil)
   (f_features :initform nil)
   (f_NO_COPY :initform nil)))

(defvar ImageSwtRotationUtil.jcell_instance :jnone)
(defun ImageSwtRotationUtil.jstatic_instance ()
  (when (eq ImageSwtRotationUtil.jcell_instance :jnone) (setq ImageSwtRotationUtil.jcell_instance nil) (setq ImageSwtRotationUtil.jcell_instance (ImageSwtRotationUtil.jnew_0)))
  ImageSwtRotationUtil.jcell_instance)
(defun ImageSwtRotationUtil.jset_instance (value) (setq ImageSwtRotationUtil.jcell_instance value))
(gv-define-simple-setter ImageSwtRotationUtil.jstatic_instance ImageSwtRotationUtil.jset_instance)

    
(defun ImageSwtRotationUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ImageSwtRotationUtil.jstatic_instance)))))

    
(defun ImageSwtRotationUtil.jnew_0 ()
  (let ((this (make-instance 'ImageSwtRotationUtil)))
    (ImageSwtRotationUtil.jinit_0 this)
    this))

(defun ImageSwtRotationUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_imageUtil) (ImageUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gameFeatureFactory) (GameFeatureFactory.jm_getInstance_0))
    (setf (slot-value this 'f_features) (Features.jm_getInstance_0))
    (setf (slot-value this 'f_NO_COPY) "SWT should not copy images after initial loading as the alpha is not honored")
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getRotatedImage_2) (cl-defgeneric jm_getRotatedImage_2 (this p1 p2)))
(cl-defmethod jm_getRotatedImage_2 ((this ImageSwtRotationUtil) l_bufferedImage l_totalAngle)
  (let ()
    (cl-block jreturn
        (if (not (jm_isFeature_1 (JR.lexicalField this 'f_features) (slot-value (JR.lexicalField this 'f_gameFeatureFactory) 'f_POST_IMAGE_LOADING_MODIFICATION)))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.lexicalField this 'f_NO_COPY) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
            (cl-return-from jreturn l_bufferedImage)))
        (cl-return-from jreturn l_bufferedImage))))

    
(unless (fboundp 'jm_getRotatedImage2_4) (cl-defgeneric jm_getRotatedImage2_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_getRotatedImage2_4 ((this ImageSwtRotationUtil) l_bufferedImage l_newBufferedImage l_gc l_angle)
  (let ()
    (cl-block jreturn
        (if (not (jm_isFeature_1 (JR.lexicalField this 'f_features) (slot-value (JR.lexicalField this 'f_gameFeatureFactory) 'f_POST_IMAGE_LOADING_MODIFICATION)))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.lexicalField this 'f_NO_COPY) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
            (cl-return-from jreturn l_bufferedImage)))
        (cl-return-from jreturn l_bufferedImage))))

    
(unless (fboundp 'jm_rotateImage_4) (cl-defgeneric jm_rotateImage_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_rotateImage_4 ((this ImageSwtRotationUtil) l_originalSwtImage l_newSwtImage l_gc l_totalAngle)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getRotatedImage2_4 this l_originalSwtImage l_newSwtImage l_gc l_totalAngle)))))

    
(unless (fboundp 'jm_getRotatedImageSWT_4) (cl-defgeneric jm_getRotatedImageSWT_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_getRotatedImageSWT_4 ((this ImageSwtRotationUtil) l_bufferedImage l_newSwtImage l_gc l_totalAngle)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getRotatedImage2_4 this l_bufferedImage l_newSwtImage l_gc l_totalAngle)))))

    
(unless (fboundp 'jm_getRotatedImages_3) (cl-defgeneric jm_getRotatedImages_3 (this p1 p2 p3)))
(cl-defmethod jm_getRotatedImages_3 ((this ImageSwtRotationUtil) l_bufferedImage l_numberOfFrames l_totalAngle)
  (let (l_bufferedImageArray l_angle l_size l_index)
    (cl-block jreturn
        (setf l_bufferedImageArray (JR.newArray nil l_numberOfFrames))
        (setf l_angle 0)
        (setf l_size (length l_bufferedImageArray))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_angle (JR.i32 (* (JR.idiv l_totalAngle l_size) l_index)))
            (setf (aref l_bufferedImageArray l_index) (jm_getRotatedImage_2 this l_bufferedImage l_angle)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_bufferedImageArray))))

    
(unless (fboundp 'jm_createSpriteImage_1) (cl-defgeneric jm_createSpriteImage_1 (this p1)))
(cl-defmethod jm_createSpriteImage_1 ((this ImageSwtRotationUtil) l_bufferedImageArray)
  (let (l_columns l_rows l_size l_firstBufferedImage l_imageData l_bufferedImage l_gc l_columnIndex l_rowIndex l_nextBufferedImage l_index)
    (cl-block jreturn
        (setf l_columns 9)
        (setf l_rows 0)
        (setf l_size (length l_bufferedImageArray))
        (if (< l_size l_columns)
            (progn
            (setf l_columns l_size)))
        (setf l_rows (JR.idiv l_size l_columns))
        (if (/= (JR.rem l_size l_columns) 0)
            (progn
            (setf l_rows (JR.i32 (+ l_rows 1)))))
        (setf l_firstBufferedImage (aref l_bufferedImageArray 0))
        (setf l_imageData (jm_getImageData_0 l_firstBufferedImage))
        (setf l_bufferedImage (jm_create_2 (JR.lexicalField this 'f_imageUtil) (JR.i32 (* (slot-value l_imageData 'f_width) l_columns)) (JR.i32 (* (slot-value l_imageData 'f_height) l_rows))))
        (setf l_gc (GC.jnew_1 l_bufferedImage))
        (jm_setAntialias_1 l_gc (SWT.jstatic_ON))
        (jm_setInterpolation_1 l_gc (SWT.jstatic_HIGH))
        (setf l_columnIndex 0)
        (setf l_rowIndex 0)
        (setf l_nextBufferedImage nil)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (if (and (/= (JR.idiv l_index 9) 0) (= (JR.rem l_index 9) 0))
                (progn
                (setf l_rowIndex (JR.i32 (+ l_rowIndex 1)))
                (setf l_columnIndex 0)))
            (setf l_nextBufferedImage (aref l_bufferedImageArray l_index))
            (setf l_imageData (jm_getImageData_0 l_nextBufferedImage))
            (jm_drawImage_9 l_gc l_bufferedImage 0 0 (slot-value (jm_getBounds_0 l_bufferedImage) 'f_width) (slot-value (jm_getBounds_0 l_bufferedImage) 'f_height) (JR.i32 (* (slot-value l_imageData 'f_width) l_columnIndex)) (JR.i32 (* (slot-value l_imageData 'f_height) l_rowIndex)) (slot-value l_imageData 'f_width) (slot-value l_imageData 'f_height))
            (setf l_columnIndex (JR.i32 (+ l_columnIndex 1))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (jm_dispose_0 l_gc)
        (cl-return-from jreturn l_bufferedImage))))


(JR.classPackage "ImageSwtRotationUtil" "org.allbinary.media.image")

