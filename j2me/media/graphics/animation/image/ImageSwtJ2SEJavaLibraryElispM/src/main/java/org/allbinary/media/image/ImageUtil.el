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
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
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
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_commonSeps) (CommonSeps.jm_getInstance_0))
    (setf (slot-value this 'f_IIOIMAGE_POOL_NAME) "IIOIMAGE_POOL_NAME")
    (setf (slot-value this 'f_CREATE_BUFFERED_IMAGE) "createBufferedImage")
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) l_e))) (t (signal (car jcaught) (cdr jcaught))))))))
  this)

    
(unless (fboundp 'jm_create_2) (cl-defgeneric jm_create_2 (this p1 p2)))
(cl-defmethod jm_create_2 ((this ImageUtil) l_width l_height)
  (let (l_display)
    (cl-block jreturn
        (setf l_display (jm_getDisplay_0 (BareMain.jstatic_shell)))
        (cl-return-from jreturn (EclipseImage.jnew_3 l_display l_width l_height)))))

    
(unless (fboundp 'jm_createBufferedImage_3) (cl-defgeneric jm_createBufferedImage_3 (this p1 p2 p3)))
(cl-defmethod jm_createBufferedImage_3 ((this ImageUtil) l_bufferedImageArray l_percent l_scale)
  (let (l_size l_scaledBufferedImageArray l_bufferedImage l_imageData l_newWidth l_newHeight l_index)
    (cl-block jreturn
        (setf l_size (length l_bufferedImageArray))
        (setf l_scaledBufferedImageArray (JR.newArray nil l_size))
        (setf l_bufferedImage nil)
        (setf l_imageData nil)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_bufferedImage (aref l_bufferedImageArray l_index))
            (setf l_imageData (jm_getImageData_0 l_bufferedImage))
            (setf l_newWidth (JR.idiv (JR.i32 (* (slot-value l_imageData 'f_width) l_percent)) 100))
            (setf l_newHeight (JR.idiv (JR.i32 (* (slot-value l_imageData 'f_height) l_percent)) 100))
            (setf (aref l_scaledBufferedImageArray l_index) (jm_createBufferedImage5_4 this l_bufferedImage l_newWidth l_newHeight l_scale)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_scaledBufferedImageArray))))

    
(unless (fboundp 'jm_createBufferedImage2_3) (cl-defgeneric jm_createBufferedImage2_3 (this p1 p2 p3)))
(cl-defmethod jm_createBufferedImage2_3 ((this ImageUtil) l_bufferedImageArray l_percent l_scale)
  (let (l_size l_scaledBufferedImageArray l_bufferedImage l_imageData l_newWidth l_newHeight l_index)
    (cl-block jreturn
        (setf l_size (length l_bufferedImageArray))
        (setf l_scaledBufferedImageArray (JR.newArray nil l_size))
        (setf l_bufferedImage nil)
        (setf l_imageData nil)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_bufferedImage (aref l_bufferedImageArray l_index))
            (setf l_imageData (jm_getImageData_0 l_bufferedImage))
            (setf l_newWidth (JR.i32 (* (float (slot-value l_imageData 'f_width)) l_percent)))
            (setf l_newHeight (JR.i32 (* (float (slot-value l_imageData 'f_height)) l_percent)))
            (setf (aref l_scaledBufferedImageArray l_index) (jm_createBufferedImage5_4 this l_bufferedImage l_newWidth l_newHeight l_scale)))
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
            (setf (aref l_scaledBufferedImageArray l_index) (jm_createBufferedImage5_4 this (aref l_bufferedImageArray l_index) l_width l_height l_scale)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_scaledBufferedImageArray))))

    
(unless (fboundp 'jm_createBufferedImage4_3) (cl-defgeneric jm_createBufferedImage4_3 (this p1 p2 p3)))
(cl-defmethod jm_createBufferedImage4_3 ((this ImageUtil) l_bufferedImage l_newWidth l_newHeight)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_createBufferedImage5_4 this l_bufferedImage l_newWidth l_newHeight t)))))

    
(unless (fboundp 'jm_createBufferedImage5_4) (cl-defgeneric jm_createBufferedImage5_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_createBufferedImage5_4 ((this ImageUtil) l_bufferedImage l_newWidth l_newHeight l_scale)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_createBufferedImage6_5 this l_bufferedImage l_newWidth l_newHeight l_scale nil)))))

    
(unless (fboundp 'jm_createBufferedImage6_5) (cl-defgeneric jm_createBufferedImage6_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_createBufferedImage6_5 ((this ImageUtil) l_bufferedImage l_newWidth l_newHeight l_scale l_allowTranslate)
  (let (l_imageData l_width l_height l_d_newWidth l_d_newHeight l_widthRatio l_heightRatio l_ratioX l_ratioY l_dx l_dy l_newBufferedImage l_gc l_affineTransform)
    (cl-block jreturn
        (setf l_imageData (jm_getImageData_0 l_bufferedImage))
        (setf l_width (float (slot-value l_imageData 'f_width)))
        (setf l_height (float (slot-value l_imageData 'f_height)))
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
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendfloat_1 (jm_append_1 (jm_appendfloat_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_appendfloat_1 (jm_append_1 (jm_appendfloat_1 (StringMaker.jnew_0) l_width) (slot-value (JR.lexicalField this 'f_commonSeps) 'f_FORWARD_SLASH)) l_height) (slot-value (JR.lexicalField this 'f_commonSeps) 'f_COLON)) l_newWidth) (slot-value (JR.lexicalField this 'f_commonSeps) 'f_FORWARD_SLASH)) l_newHeight) (slot-value (JR.lexicalField this 'f_commonSeps) 'f_COLON)) l_widthRatio) (slot-value (JR.lexicalField this 'f_commonSeps) 'f_FORWARD_SLASH)) l_heightRatio)) this (JR.lexicalField this 'f_CREATE_BUFFERED_IMAGE))
        (setf l_dx 0.0)
        (setf l_dy 0.0)
        (if (and (not l_scale) l_allowTranslate)
            (progn
            (setf l_dx (/ (- (float l_newWidth) l_width) 2.0))
            (setf l_dy (/ (- (float l_newHeight) l_height) 2.0))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendfloat_1 (jm_append_1 (jm_appendfloat_1 (jm_append_1 (StringMaker.jnew_0) "Translate dx: ") l_dx) " dy: ") l_dy)) this (JR.lexicalField this 'f_CREATE_BUFFERED_IMAGE))))
        (setf l_newBufferedImage (EclipseImage.jnew_3 (jm_getDisplay_0 (BareMain.jstatic_shell)) l_newWidth l_newHeight))
        (setf l_gc (GC.jnew_1 l_newBufferedImage))
        (setf l_affineTransform (Transform.jnew_1 (jm_getDevice_0 l_gc)))
        (jm_scale_2 l_affineTransform l_ratioX l_ratioY)
        (jm_translate_2 l_affineTransform l_dx l_dy)
        (jm_setTransform_1 l_gc l_affineTransform)
        (jm_setAntialias_1 l_gc (SWT.jstatic_ON))
        (jm_setInterpolation_1 l_gc (SWT.jstatic_HIGH))
        (jm_drawImage_9 l_gc l_bufferedImage 0 0 (slot-value (jm_getBounds_0 l_bufferedImage) 'f_width) (slot-value (jm_getBounds_0 l_bufferedImage) 'f_height) 0 0 l_newWidth l_newHeight)
        (jm_dispose_0 l_gc)
        (cl-return-from jreturn l_newBufferedImage))))

    
(unless (fboundp 'jm_drawTransformedImage_6) (cl-defgeneric jm_drawTransformedImage_6 (this p1 p2 p3 p4 p5 p6)))
(cl-defmethod jm_drawTransformedImage_6 ((this ImageUtil) l_image l_parent l_dx l_dy l_width l_height)
  (let (l_imageCanvas l_gc l_affineTransform)
    (cl-block jreturn
        (setf l_imageCanvas (EclipseCanvas.jnew_2 l_parent (SWT.jstatic_NONE)))
        (jm_addPaintListener_1 l_imageCanvas (let ((janon (make-instance 'JAnonymous_org_allbinary_media_image_ImageUtil_1))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_event) 
  (let (l_gc l_affineTransform)
    (cl-block jreturn
                (setf l_gc (slot-value l_event 'f_gc))
                (setf l_affineTransform (Transform.jnew_1 (jm_getDevice_0 l_gc)))
                (jm_translate_2 l_affineTransform l_dx l_dy)
                (jm_setAntialias_1 l_gc (SWT.jstatic_ON))
                (jm_setInterpolation_1 l_gc (SWT.jstatic_HIGH))
                (jm_drawImage_9 l_gc l_image 0 0 (slot-value (jm_getBounds_0 l_image) 'f_width) (slot-value (jm_getBounds_0 l_image) 'f_height) 0 0 l_width l_height)))))) (JR.superInit "PaintListener" 0 janon ) janon))
        (cl-return-from jreturn l_imageCanvas))))

    
(unless (fboundp 'jm_toString_1) (cl-defgeneric jm_toString_1 (this p1)))
(cl-defmethod jm_toString_1 ((this ImageUtil) l_bufferedImage)
  (let (l_commonLabels l_stringBuffer l_imageData)
    (cl-block jreturn
        (setf l_commonLabels (CommonLabels.jm_getInstance_0))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (setf l_imageData (jm_getImageData_0 l_bufferedImage))
        (jm_append_1 l_stringBuffer " org.eclipse.swt.graphics.Image: ")
        (jm_append_1 l_stringBuffer (slot-value l_commonLabels 'f_WIDTH_LABEL))
        (jm_appendint_1 l_stringBuffer (slot-value l_imageData 'f_width))
        (jm_append_1 l_stringBuffer (slot-value l_commonLabels 'f_HEIGHT_LABEL))
        (jm_appendint_1 l_stringBuffer (slot-value l_imageData 'f_height))
        (jm_append_1 l_stringBuffer " Type: ")
        (jm_appendint_1 l_stringBuffer (slot-value l_imageData 'f_type))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))


(JR.classPackage "ImageUtil" "org.allbinary.media.image")

(defclass JAnonymous_org_allbinary_media_image_ImageUtil_1 (PaintListener) ((jcallbacks :initform [])))
(JR.defmethod jm_paintControl_1 ((this JAnonymous_org_allbinary_media_image_ImageUtil_1) l_event) (funcall (aref (slot-value this 'jcallbacks) 0) this l_event))

