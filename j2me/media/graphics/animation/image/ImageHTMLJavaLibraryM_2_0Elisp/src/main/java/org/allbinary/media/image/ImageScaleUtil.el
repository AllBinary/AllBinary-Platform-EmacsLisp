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

(defclass ImageScaleUtil (JObject)
  ((f_playnUtil :initform nil)))

(defvar ImageScaleUtil.jcell_instance :jnone)
(defun ImageScaleUtil.jstatic_instance ()
  (when (eq ImageScaleUtil.jcell_instance :jnone) (setq ImageScaleUtil.jcell_instance nil) (setq ImageScaleUtil.jcell_instance (ImageScaleUtil.jnew_0)))
  ImageScaleUtil.jcell_instance)
(defun ImageScaleUtil.jset_instance (value) (setq ImageScaleUtil.jcell_instance value))
(gv-define-simple-setter ImageScaleUtil.jstatic_instance ImageScaleUtil.jset_instance)

    
(defun ImageScaleUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ImageScaleUtil.jstatic_instance)))))

    
(defun ImageScaleUtil.jnew_0 ()
  (let ((this (make-instance 'ImageScaleUtil)))
    (ImageScaleUtil.jinit_0 this)
    this))

(defun ImageScaleUtil.jinit_0 (this)
    (setf (slot-value this 'f_playnUtil) (HTMLPlaynUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_createImage2_7) (cl-defgeneric jm_createImage2_7 (this p1 p2 p3 p4 p5 p6 p7)))
(cl-defmethod jm_createImage2_7 ((this ImageScaleUtil) l_imageCache l_originalImage l_scaleNominatorX l_scaleDenominatorX l_scaleNominatorY l_scaleDenominatorY l_cached)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_createImage3_8 this l_imageCache l_originalImage l_scaleNominatorX l_scaleDenominatorX l_scaleNominatorY l_scaleDenominatorY l_cached t)))))

    
(unless (fboundp 'jm_createImage3_8) (cl-defgeneric jm_createImage3_8 (this p1 p2 p3 p4 p5 p6 p7 p8)))
(cl-defmethod jm_createImage3_8 ((this ImageScaleUtil) l_imageCache l_originalImage l_scaleNominatorX l_scaleDenominatorX l_scaleNominatorY l_scaleDenominatorY l_cached l_mutable)
  (let (l_scaleX l_scaleY)
    (cl-block jreturn
        (setf l_scaleX (/ l_scaleNominatorX l_scaleDenominatorX))
        (setf l_scaleY (/ l_scaleNominatorY l_scaleDenominatorY))
        (cl-return-from jreturn (jm_createImage_5 this l_imageCache l_originalImage l_scaleX l_scaleY l_cached)))))

    
(unless (fboundp 'jm_createImage_5) (cl-defgeneric jm_createImage_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_createImage_5 ((this ImageScaleUtil) l_imageCache l_originalImage l_scaleX l_scaleY l_cached)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_createImageInternal_3 this l_originalImage l_scaleX l_scaleY)))))

    
(unless (fboundp 'jm_createImageInternal_3) (cl-defgeneric jm_createImageInternal_3 (this p1 p2 p3)))
(cl-defmethod jm_createImageInternal_3 ((this ImageScaleUtil) l_originalImage l_scaleX l_scaleY)
  (let (l_image l_originalPlayNImage l_originalHTMLImage l_htmlImage l_canvasImage l_canvas)
    (cl-block jreturn
        (setf l_image (jm_createImageWH_2 (ImageCreationUtil.jm_getInstance_0) (JR.i32 (* (float (jm_getWidth_0 l_originalImage)) l_scaleX)) (JR.i32 (* (float (jm_getHeight_0 l_originalImage)) l_scaleY))))
        (if (jm_isMutable_0 l_image)
            (progn
            (setf l_originalPlayNImage nil)
            (if (jm_isMutable_0 l_originalImage)
                (progn
                (setf l_originalHTMLImage l_originalImage)
                (setf l_originalPlayNImage (jm_getImage_0 l_originalHTMLImage)))
                (progn
                (setf l_originalHTMLImage l_originalImage)
                (setf l_originalPlayNImage (jm_getImage_0 l_originalHTMLImage))))
            (setf l_htmlImage l_image)
            (setf l_canvasImage (jm_getImage_0 l_htmlImage))
            (setf l_canvas (jm_getCanvas_1 (JR.lexicalField this 'f_playnUtil) l_canvasImage))
            (jm_drawScale_9 l_canvas l_originalPlayNImage 0 0 (jm_getWidth_0 l_image) (jm_getHeight_0 l_image) 0 0 (jm_getWidth_0 l_originalImage) (jm_getHeight_0 l_originalImage))
            (cl-return-from jreturn l_image))
            (progn
            (JR.throw (JR.newException "Exception" "Not Mutable")))))))


(JR.classPackage "ImageScaleUtil" "org.allbinary.media.image")

