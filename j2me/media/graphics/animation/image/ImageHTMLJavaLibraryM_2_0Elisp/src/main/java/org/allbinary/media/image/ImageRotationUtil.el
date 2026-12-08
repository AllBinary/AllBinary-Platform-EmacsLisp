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

(defclass ImageRotationUtil (JObject)
  ((f_playnUtil :initform nil)))

(defvar ImageRotationUtil.jcell_instance :jnone)
(defun ImageRotationUtil.jstatic_instance ()
  (when (eq ImageRotationUtil.jcell_instance :jnone) (setq ImageRotationUtil.jcell_instance nil) (setq ImageRotationUtil.jcell_instance (ImageRotationUtil.jnew_0)))
  ImageRotationUtil.jcell_instance)
(defun ImageRotationUtil.jset_instance (value) (setq ImageRotationUtil.jcell_instance value))
(gv-define-simple-setter ImageRotationUtil.jstatic_instance ImageRotationUtil.jset_instance)

    
(defun ImageRotationUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ImageRotationUtil.jstatic_instance)))))

    
(defun ImageRotationUtil.jnew_0 ()
  (let ((this (make-instance 'ImageRotationUtil)))
    (ImageRotationUtil.jinit_0 this)
    this))

(defun ImageRotationUtil.jinit_0 (this)
    (setf (slot-value this 'f_playnUtil) (HTMLPlaynUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_rotateImage_3) (cl-defgeneric jm_rotateImage_3 (this p1 p2 p3)))
(cl-defmethod jm_rotateImage_3 ((this ImageRotationUtil) l_originalImage l_image l_totalAngle)
  (let (l_htmlImage l_canvasImage l_canvas l_image2)
    (cl-block jreturn
        (if (jm_isMutable_0 l_image)
            (progn
            (setf l_htmlImage l_image)
            (setf l_canvasImage (jm_getImage_0 l_htmlImage))
            (setf l_canvas (jm_getCanvas_1 (JR.lexicalField this 'f_playnUtil) l_canvasImage))
            (jm_save_0 l_canvas)
            (jm_clear_0 l_canvas)
            (jm_translate_2 l_canvas (JR.idiv (jm_getWidth_0 l_originalImage) 2) (JR.idiv (jm_getHeight_0 l_originalImage) 2))
            (setf l_image2 (jm_rotateImageCanvasSurface_4 this l_originalImage l_image l_canvas l_totalAngle))
            (jm_drawImage_3 this l_originalImage l_image l_canvas)
            (jm_restore_0 l_canvas)
            (cl-return-from jreturn l_image2))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_rotateImageCanvasSurfaceClear_4) (cl-defgeneric jm_rotateImageCanvasSurfaceClear_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_rotateImageCanvasSurfaceClear_4 ((this ImageRotationUtil) l_originalImage l_image l_canvasSurface l_totalAngle)
  (let ()
    (cl-block jreturn
        (if (jm_isMutable_0 l_image)
            (progn
            (jm_translate_2 l_canvasSurface (JR.idiv (JR.i32 (- (jm_getWidth_0 l_originalImage))) 2) (JR.idiv (JR.i32 (- (jm_getHeight_0 l_originalImage))) 2))
            (jm_clear_0 l_canvasSurface)
            (jm_translate_2 l_canvasSurface (JR.idiv (jm_getWidth_0 l_originalImage) 2) (JR.idiv (jm_getHeight_0 l_originalImage) 2))
            (cl-return-from jreturn (jm_rotateImageCanvasSurface_4 this l_originalImage l_image l_canvasSurface l_totalAngle)))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_rotateImageCanvasSurface_4) (cl-defgeneric jm_rotateImageCanvasSurface_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_rotateImageCanvasSurface_4 ((this ImageRotationUtil) l_originalImage l_image l_canvasSurface l_totalAngle)
  (let ()
    (cl-block jreturn
        (if (jm_isMutable_0 l_image)
            (progn
            (jm_rotate_1 l_canvasSurface (float (JR.math_toRadians l_totalAngle)))
            (cl-return-from jreturn l_image))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_drawImage_3) (cl-defgeneric jm_drawImage_3 (this p1 p2 p3)))
(cl-defmethod jm_drawImage_3 ((this ImageRotationUtil) l_originalImage l_image l_canvasSurface)
  (let (l_originalPlayNImage l_originalHTMLImage)
    (cl-block jreturn
        (setf l_originalPlayNImage nil)
        (if (jm_isMutable_0 l_originalImage)
            (progn
            (setf l_originalHTMLImage l_originalImage)
            (setf l_originalPlayNImage (jm_getImage_0 l_originalHTMLImage)))
            (progn
            (setf l_originalHTMLImage l_originalImage)
            (setf l_originalPlayNImage (jm_getImage_0 l_originalHTMLImage))))
        (jm_draw_3 l_canvasSurface l_originalPlayNImage (JR.idiv (JR.i32 (- (jm_getWidth_0 l_originalImage))) 2) (JR.idiv (JR.i32 (- (jm_getHeight_0 l_originalImage))) 2)))))

    
(unless (fboundp 'jm_createRotatedImage_2) (cl-defgeneric jm_createRotatedImage_2 (this p1 p2)))
(cl-defmethod jm_createRotatedImage_2 ((this ImageRotationUtil) l_originalImage l_rotationInDegrees)
  (let (l_image l_rotatedImage)
    (cl-block jreturn
        (setf l_image (jm_createImageWH_2 (ImageCreationUtil.jm_getInstance_0) (jm_getWidth_0 l_originalImage) (jm_getHeight_0 l_originalImage)))
        (setf l_rotatedImage (jm_rotateImage_3 this l_originalImage l_image l_rotationInDegrees))
        (if (null l_rotatedImage)
            (progn
            (JR.throw (JR.newException "Exception" "Not Mutable"))))
        (cl-return-from jreturn l_rotatedImage))))


(JR.classPackage "ImageRotationUtil" "org.allbinary.media.image")

