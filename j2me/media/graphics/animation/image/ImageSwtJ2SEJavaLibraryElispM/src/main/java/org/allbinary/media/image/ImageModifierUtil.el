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
;;;; package org.allbinary.media.image

(defclass ImageModifierUtil (JObject)
  ((f_logUtil :initform nil)
   (f_imageCopyUtil :initform nil)
   (f_features :initform nil)))

(defvar ImageModifierUtil.jcell_instance :jnone)
(defun ImageModifierUtil.jstatic_instance ()
  (when (eq ImageModifierUtil.jcell_instance :jnone) (setq ImageModifierUtil.jcell_instance nil) (setq ImageModifierUtil.jcell_instance (ImageModifierUtil.jnew_0)))
  ImageModifierUtil.jcell_instance)
(defun ImageModifierUtil.jset_instance (value) (setq ImageModifierUtil.jcell_instance value))
(gv-define-simple-setter ImageModifierUtil.jstatic_instance ImageModifierUtil.jset_instance)

(defun ImageModifierUtil.jnew_0 ()
  (let ((this (make-instance 'ImageModifierUtil)))
    (ImageModifierUtil.jinit_0 this)
    this))

(defun ImageModifierUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_imageCopyUtil) (ImageCopyUtil.jm_getInstance_0))
    (setf (slot-value this 'f_features) (Features.jm_getInstance_0))
  this)

    
(defun ImageModifierUtil.jm_getInstanceOrCreate_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ImageModifierUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_setBasicColorP_1) (cl-defgeneric jm_setBasicColorP_1 (this p1)))
(cl-defmethod jm_setBasicColorP_1 ((this ImageModifierUtil) l_basicColor)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_setColor_4) (cl-defgeneric jm_setColor_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_setColor_4 ((this ImageModifierUtil) l_unusedOriginalImage l_image l_imageIndex l_basicColor)
  (let (l_newBufferedImage l_swtImage l_r l_g l_b l_width l_height l_imageData l_rx l_gx l_bx l_index3 l_index2 l_index)
    (cl-block jreturn
        (setf l_newBufferedImage nil)
        (if (jm_isMutable_0 l_image)
            (progn
            (setf l_swtImage l_image)
            (setf l_newBufferedImage (jm_getImage_0 l_swtImage)))
            (progn
            (setf l_swtImage l_image)
            (setf l_newBufferedImage (jm_getImage_0 l_swtImage))))
        (setf l_r (slot-value l_basicColor 'f_red))
        (setf l_g (slot-value l_basicColor 'f_green))
        (setf l_b (slot-value l_basicColor 'f_blue))
        (setf l_width (jm_getWidth_0 l_image))
        (setf l_height (jm_getHeight_0 l_image))
        (setf l_imageData (jm_getImageData_0 l_newBufferedImage))
        (if (= (slot-value l_imageData 'f_depth) 24)
            (progn
            (setf l_rx 0)
            (setf l_gx 0)
            (setf l_bx 0)
            (setf l_index3 0)
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_width)
                    (cl-block jcontinue
                (progn
                    (setf l_index2 0)
                    (cl-block jbreak (while (< l_index2 l_height)
                        (cl-block jcontinue
                    (setf l_index3 (JR.i32 (+ (JR.i32 (* l_index2 (slot-value l_imageData 'f_bytesPerLine))) (JR.i32 (* l_index 4)))))
                    (setf l_rx (JR.i32 (ash (logand (aref (slot-value l_imageData 'f_data) l_index3) #xFF) (logand 16 31))))
                    (setf l_gx (JR.i32 (ash (logand (aref (slot-value l_imageData 'f_data) (JR.i32 (+ l_index3 1))) #xFF) (logand 8 31))))
                    (setf l_bx (logand (aref (slot-value l_imageData 'f_data) (JR.i32 (+ l_index3 2))) #xFF))
                    (if (or (or (/= l_rx 0) (/= l_gx 0)) (/= l_bx 0))
                        (progn
                        (setf (aref (slot-value l_imageData 'f_data) l_index3) (JR.i8 l_r))
                        (setf (aref (slot-value l_imageData 'f_data) (JR.i32 (+ l_index3 1))) (JR.i8 l_g))
                        (setf (aref (slot-value l_imageData 'f_data) (JR.i32 (+ l_index3 2))) (JR.i8 l_b)))))
                        (setf l_index2 (JR.i32 (+ l_index2 1)))))))
                    (setf l_index (JR.i32 (+ l_index 1)))))))))))

    
(unless (fboundp 'jm_changeColor_4) (cl-defgeneric jm_changeColor_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_changeColor_4 ((this ImageModifierUtil) l_unusedOriginalImage l_image l_imageIndex l_basicColor)
  (let (l_openGLESImage l_newBufferedImage l_swtImage l_MAX l_r l_g l_b l_rx l_gx l_bx l_imageData l_size l_index)
    (cl-block jreturn
        (if (jm_isFeature_1 (JR.lexicalField this 'f_features) (slot-value (OpenGLFeatureFactory.jm_getInstance_0) 'f_OPENGL))
            (progn
            (if (>= (jm_getType_0 l_image) (OpenGLESImage.jstatic_TYPE))
                (progn
                (setf l_openGLESImage (SwtOpenGLESImageBridge.jm_getOpenGLESImage_1 l_image))
                (setf (slot-value l_openGLESImage 'f_imageProcessor) (ModifierOpenGLESImageProcessor.jm_getInstance_0))
                (setf (slot-value (slot-value l_openGLESImage 'f_openGLESImageProperties) 'f_redf) (jm_getRedComponent_0 l_basicColor))
                (setf (slot-value (slot-value l_openGLESImage 'f_openGLESImageProperties) 'f_greenf) (jm_getGreenComponent_0 l_basicColor))
                (setf (slot-value (slot-value l_openGLESImage 'f_openGLESImageProperties) 'f_bluef) (jm_getBlueComponent_0 l_basicColor))
                (cl-return-from jreturn)))))
        (setf l_newBufferedImage nil)
        (if (jm_isMutable_0 l_image)
            (progn
            (setf l_swtImage l_image)
            (setf l_newBufferedImage (jm_getImage_0 l_swtImage)))
            (progn
            (setf l_swtImage l_image)
            (setf l_newBufferedImage (jm_getImage_0 l_swtImage))))
        (setf l_MAX 255.0)
        (setf l_r (/ (float (slot-value l_basicColor 'f_red)) l_MAX))
        (setf l_g (/ (float (slot-value l_basicColor 'f_green)) l_MAX))
        (setf l_b (/ (float (slot-value l_basicColor 'f_blue)) l_MAX))
        (setf l_rx 0)
        (setf l_gx 0)
        (setf l_bx 0)
        (setf l_imageData (jm_getImageData_0 l_newBufferedImage))
        (if (= (slot-value l_imageData 'f_depth) 24)
            (progn
            (setf l_size (length (slot-value l_imageData 'f_data)))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_rx (JR.i32 (ash (logand (aref (slot-value l_imageData 'f_data) l_index) #xFF) (logand 16 31))))
                (setf l_gx (JR.i32 (ash (logand (aref (slot-value l_imageData 'f_data) (JR.i32 (+ l_index 1))) #xFF) (logand 8 31))))
                (setf l_bx (logand (aref (slot-value l_imageData 'f_data) (JR.i32 (+ l_index 2))) #xFF))
                (setf l_rx (JR.i32 (* l_rx l_r)))
                (setf l_gx (JR.i32 (* l_gx l_g)))
                (setf l_bx (JR.i32 (* l_bx l_b)))
                (setf (aref (slot-value l_imageData 'f_data) l_index) (JR.i8 l_rx))
                (setf (aref (slot-value l_imageData 'f_data) (JR.i32 (+ l_index 1))) (JR.i8 l_gx))
                (setf (aref (slot-value l_imageData 'f_data) (JR.i32 (+ l_index 2))) (JR.i8 l_bx)))
                    (setf l_index (JR.i32 (+ l_index 4)))))))))))

    
(unless (fboundp 'jm_setAlpha_4) (cl-defgeneric jm_setAlpha_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_setAlpha_4 ((this ImageModifierUtil) l_unusedOriginalImage l_image l_imageIndex l_alphaInt)
  (let (l_openGLESImage)
    (cl-block jreturn
        (if (jm_isFeature_1 (JR.lexicalField this 'f_features) (slot-value (OpenGLFeatureFactory.jm_getInstance_0) 'f_OPENGL))
            (progn
            (if (>= (jm_getType_0 l_image) (OpenGLESImage.jstatic_TYPE))
                (progn
                (setf l_openGLESImage (SwtOpenGLESImageBridge.jm_getOpenGLESImage_1 l_image))
                (setf (slot-value l_openGLESImage 'f_imageProcessor) (ModifierOpenGLESImageProcessor.jm_getInstance_0))
                (setf (slot-value (slot-value l_openGLESImage 'f_openGLESImageProperties) 'f_alphaf) (/ (float l_alphaInt) 255.0))
                (cl-return-from jreturn)))))
        (jm_setAlphaSWT_2 this l_image l_alphaInt))))

    
(unless (fboundp 'jm_setAlphaSWT_2) (cl-defgeneric jm_setAlphaSWT_2 (this p1 p2)))
(cl-defmethod jm_setAlphaSWT_2 ((this ImageModifierUtil) l_image l_alphaInt)
  (let (l_alpha l_newBufferedImage l_swtImage)
    (cl-block jreturn
        (setf l_alpha (JR.i8 l_alphaInt))
        (setf l_newBufferedImage nil)
        (if (jm_isMutable_0 l_image)
            (progn
            (setf l_swtImage l_image)
            (setf l_newBufferedImage (jm_getImage_0 l_swtImage)))
            (progn
            (setf l_swtImage l_image)
            (setf l_newBufferedImage (jm_getImage_0 l_swtImage))))
        (setf (slot-value (jm_getImageData_0 l_newBufferedImage) 'f_alpha) l_alpha))))

    
(unless (fboundp 'jm_getImageArray_1) (cl-defgeneric jm_getImageArray_1 (this p1)))
(cl-defmethod jm_getImageArray_1 ((this ImageModifierUtil) l_originalImageArray)
  (let (l_newImageArray l_size l_originalImage l_image l_index l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_newImageArray (JR.newArray nil (length l_originalImageArray)))
            (setf l_size (length l_newImageArray))
            (setf l_originalImage nil)
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_originalImage (aref l_originalImageArray l_index))
                (setf l_image (jm_createImage_1 (JR.lexicalField this 'f_imageCopyUtil) l_originalImage))
                (setf (aref l_newImageArray l_index) l_image))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (cl-return-from jreturn l_newImageArray)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (PreLogUtil.jm_putOE_4 (slot-value l_commonStrings 'f_EXCEPTION) this "getImageArray" l_e)
            (cl-return-from jreturn l_originalImageArray))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_handleImage_3) (cl-defgeneric jm_handleImage_3 (this p1 p2 p3)))
(cl-defmethod jm_handleImage_3 ((this ImageModifierUtil) l_imageArray l_index l_image)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_reset_0) (cl-defgeneric jm_reset_0 (this)))
(cl-defmethod jm_reset_0 ((this ImageModifierUtil))
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "ImageModifierUtil" "org.allbinary.media.image")

