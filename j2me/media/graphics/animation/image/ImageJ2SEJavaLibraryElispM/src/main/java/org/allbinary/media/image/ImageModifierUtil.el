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
  ((f_imageUtil :initform nil)
   (f_colorArray :initform nil)))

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
    (setf (slot-value this 'f_imageUtil) (ImageUtil.jm_getInstance_0))
    (setf (slot-value this 'f_colorArray) (JR.tagArray "I" (JR.newArray 0 1)))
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
  (let (l_newBufferedImage l_r l_g l_b l_width l_height l_colorModel l_dataElements l_ax l_rx l_gx l_bx l_index2 l_index)
    (cl-block jreturn
        (setf l_newBufferedImage (jm_getBufferedImage_1 (JR.lexicalField this 'f_imageUtil) l_image))
        (setf l_r (slot-value l_basicColor 'f_red))
        (setf l_g (slot-value l_basicColor 'f_green))
        (setf l_b (slot-value l_basicColor 'f_blue))
        (setf l_width (jm_getWidth_0 l_image))
        (setf l_height (jm_getHeight_0 l_image))
        (setf l_colorModel nil)
        (setf l_dataElements nil)
        (setf l_ax 0)
        (setf l_rx 0)
        (setf l_gx 0)
        (setf l_bx 0)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_width)
                (cl-block jcontinue
            (progn
                (setf l_index2 0)
                (cl-block jbreak (while (< l_index2 l_height)
                    (cl-block jcontinue
                (setf l_colorModel (jm_getColorModel_0 l_newBufferedImage))
                (setf l_dataElements (jm_getDataElements_3 (jm_getRaster_0 l_newBufferedImage) l_index l_index2 nil))
                (setf l_ax (jm_getAlpha_1 l_colorModel l_dataElements))
                (setf l_rx (jm_getRed_1 l_colorModel l_dataElements))
                (setf l_gx (jm_getGreen_1 l_colorModel l_dataElements))
                (setf l_bx (jm_getBlue_1 l_colorModel l_dataElements))
                (if (or (or (/= l_rx 0) (/= l_gx 0)) (/= l_bx 0))
                    (progn
                    (jm_setRGB_3 l_newBufferedImage l_index l_index2 (logior (logior (logior (JR.i32 (ash l_ax (logand 24 31))) (JR.i32 (ash l_r (logand 16 31)))) (JR.i32 (ash l_g (logand 8 31)))) (JR.i32 l_b))))))
                    (setf l_index2 (JR.i32 (+ l_index2 1)))))))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_changeColor_4) (cl-defgeneric jm_changeColor_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_changeColor_4 ((this ImageModifierUtil) l_unusedOriginalImage l_image l_imageIndex l_basicColor)
  (let (l_newBufferedImage l_MAX l_r l_g l_b l_width l_height l_colorModel l_dataElements l_ax l_rx l_gx l_bx l_index2 l_index)
    (cl-block jreturn
        (setf l_newBufferedImage (jm_getBufferedImage_1 (JR.lexicalField this 'f_imageUtil) l_image))
        (setf l_MAX 255.0)
        (setf l_r (/ (float (slot-value l_basicColor 'f_red)) l_MAX))
        (setf l_g (/ (float (slot-value l_basicColor 'f_green)) l_MAX))
        (setf l_b (/ (float (slot-value l_basicColor 'f_blue)) l_MAX))
        (setf l_width (jm_getWidth_0 l_image))
        (setf l_height (jm_getHeight_0 l_image))
        (setf l_colorModel nil)
        (setf l_dataElements nil)
        (setf l_ax 0)
        (setf l_rx 0)
        (setf l_gx 0)
        (setf l_bx 0)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_width)
                (cl-block jcontinue
            (progn
                (setf l_index2 0)
                (cl-block jbreak (while (< l_index2 l_height)
                    (cl-block jcontinue
                (setf l_colorModel (jm_getColorModel_0 l_newBufferedImage))
                (setf l_dataElements (jm_getDataElements_3 (jm_getRaster_0 l_newBufferedImage) l_index l_index2 nil))
                (setf l_ax (jm_getAlpha_1 l_colorModel l_dataElements))
                (setf l_rx (jm_getRed_1 l_colorModel l_dataElements))
                (setf l_gx (jm_getGreen_1 l_colorModel l_dataElements))
                (setf l_bx (jm_getBlue_1 l_colorModel l_dataElements))
                (setf l_rx (JR.i32 (* l_rx l_r)))
                (setf l_gx (JR.i32 (* l_gx l_g)))
                (setf l_bx (JR.i32 (* l_bx l_b)))
                (jm_setRGB_3 l_newBufferedImage l_index l_index2 (logior (logior (logior (JR.i32 (ash l_ax (logand 24 31))) (JR.i32 (ash l_rx (logand 16 31)))) (JR.i32 (ash l_gx (logand 8 31)))) l_bx)))
                    (setf l_index2 (JR.i32 (+ l_index2 1)))))))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_setAlpha_4) (cl-defgeneric jm_setAlpha_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_setAlpha_4 ((this ImageModifierUtil) l_unusedOriginalImage l_image l_imageIndex l_alphaInt)
  (let (l_alpha l_newBufferedImage l_width l_height l_raster l_index2 l_index)
    (cl-block jreturn
        (setf l_alpha (JR.i8 l_alphaInt))
        (setf l_newBufferedImage (jm_getBufferedImage_1 (JR.lexicalField this 'f_imageUtil) l_image))
        (setf l_width (jm_getWidth_0 l_image))
        (setf l_height (jm_getHeight_0 l_image))
        (setf l_raster (jm_getAlphaRaster_0 l_newBufferedImage))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_width)
                (cl-block jcontinue
            (progn
                (setf l_index2 0)
                (cl-block jbreak (while (< l_index2 l_height)
                    (cl-block jcontinue
                (jm_getPixel_3 l_raster l_index l_index2 (JR.lexicalField this 'f_colorArray))
                (setf (aref (JR.lexicalField this 'f_colorArray) 0) (logand (JR.i32 l_alpha) (aref (JR.lexicalField this 'f_colorArray) 0)))
                (jm_setPixel_3 l_raster l_index l_index2 (JR.lexicalField this 'f_colorArray)))
                    (setf l_index2 (JR.i32 (+ l_index2 1)))))))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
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
                (setf l_image (jm_createImageWH_2 (ImageCreationUtil.jm_getInstance_0) (jm_getWidth_0 l_originalImage) (jm_getHeight_0 l_originalImage)))
                (jm_drawImage_4 (jm_getGraphics_0 l_image) l_originalImage 0 0 (Anchor.jstatic_TOP_LEFT))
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

