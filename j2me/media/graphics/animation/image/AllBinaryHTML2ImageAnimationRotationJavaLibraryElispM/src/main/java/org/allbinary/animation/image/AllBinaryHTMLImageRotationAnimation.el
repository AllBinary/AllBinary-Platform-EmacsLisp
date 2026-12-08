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
;;;; package org.allbinary.animation.image

(defclass AllBinaryHTMLImageRotationAnimation (ImageBaseRotationAnimation)
  ((f_imageRotationUtil :initform nil)
   (f_imageModifierUtil :initform nil)
   (f_originalImage :initform nil)
   (f_twoImages :initform nil)
   (f_canvasSurfaceArray :initform nil)
   (f_imageToShow :initform nil)
   (f_bufferedImageIndex :initform 0)
   (f_alphaProcessor :initform nil)))

    
(defun AllBinaryHTMLImageRotationAnimation.jnew_5 (l_originalImage l_image l_angleInfo l_totalAngle l_animationBehavior)
  (let ((this (make-instance 'AllBinaryHTMLImageRotationAnimation)))
    (AllBinaryHTMLImageRotationAnimation.jinit_5 this l_originalImage l_image l_angleInfo l_totalAngle l_animationBehavior)
    this))

(defun AllBinaryHTMLImageRotationAnimation.jinit_5 (this l_originalImage l_image l_angleInfo l_totalAngle l_animationBehavior)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "ImageBaseRotationAnimation" 4 this l_image l_angleInfo l_totalAngle l_animationBehavior)
    (setf (slot-value this 'f_imageRotationUtil) (ImageRotationUtil.jm_getInstance_0))
    (setf (slot-value this 'f_imageModifierUtil) (ImageModifierUtil.jm_getInstanceOrCreate_0))
    
    (setf (slot-value this 'f_twoImages) (JR.newArray nil 2))
    (setf (slot-value this 'f_canvasSurfaceArray) (JR.newArray nil 2))
    
    
    (setf (slot-value this 'f_alphaProcessor) (AlphaBaseProcessor.jm_getInstance_0)) nil)
        (setf (JR.lexicalField this 'f_originalImage) l_originalImage)
        (setf (JR.lexicalField this 'f_imageToShow) l_image)
        (setf (aref (JR.lexicalField this 'f_twoImages) 0) l_image)
        (setf (aref (JR.lexicalField this 'f_twoImages) 1) (jm_createImage_1 (ImageCopyUtil.jm_getInstance_0) l_image))
        (setf (aref (JR.lexicalField this 'f_canvasSurfaceArray) 0) (jm_getCanvasSurface_1 this (aref (JR.lexicalField this 'f_twoImages) 0)))
        (setf (aref (JR.lexicalField this 'f_canvasSurfaceArray) 1) (jm_getCanvasSurface_1 this (aref (JR.lexicalField this 'f_twoImages) 1)))))
  this)

    
(unless (fboundp 'jm_getCanvasSurface_1) (cl-defgeneric jm_getCanvasSurface_1 (this p1)))
(cl-defmethod jm_getCanvasSurface_1 ((this AllBinaryHTMLImageRotationAnimation) l_image)
  (let (l_htmlImage l_canvasImage l_playN l_htmlGraphics l_canvas)
    (cl-block jreturn
        (setf l_htmlImage l_image)
        (setf l_canvasImage (jm_getImage_0 l_htmlImage))
        (setf l_playN (PlayN.jm_getInstance_0))
        (setf l_htmlGraphics (jm_graphics_0 l_playN))
        (setf l_canvas (jm_get_1 l_htmlGraphics l_canvasImage))
        (jm_translate_2 l_canvas (JR.idiv (jm_getWidth_0 (JR.lexicalField this 'f_originalImage)) 2) (JR.idiv (jm_getHeight_0 (JR.lexicalField this 'f_originalImage)) 2))
        (cl-return-from jreturn l_canvas))))

    
(unless (fboundp 'jm_setBasicColorP_1) (cl-defgeneric jm_setBasicColorP_1 (this p1)))
(cl-defmethod jm_setBasicColorP_1 ((this AllBinaryHTMLImageRotationAnimation) l_basicColor)
  (let (l_changed)
    (cl-block jreturn
        (setf l_changed nil)
        (if (or (null (jm_getBasicColorP_0 this)) (/= (jm_intValue_0 (jm_getBasicColorP_0 this)) (jm_intValue_0 l_basicColor)))
            (progn
            (setf l_changed t)))
        (JR.superCall (quote ImageBaseRotationAnimation) (function jm_setBasicColorP_1) this l_basicColor)
        (if l_changed
            (progn
            (jm_updateImage_0 this))))))

    
(unless (fboundp 'jm_setAlpha_1) (cl-defgeneric jm_setAlpha_1 (this p1)))
(cl-defmethod jm_setAlpha_1 ((this AllBinaryHTMLImageRotationAnimation) l_alpha)
  (let (l_changed)
    (cl-block jreturn
        (setf l_changed nil)
        (if (not (eq (JR.lexicalField this 'f_alphaP) l_alpha))
            (progn
            (setf l_changed t)))
        (JR.superCall (quote ImageBaseRotationAnimation) (function jm_setAlpha_1) this l_alpha)
        (if l_changed
            (progn
            (setf (JR.lexicalField this 'f_alphaProcessor) (AlphaProcessor.jm_getInstance_0))
            (jm_updateImage_0 this))))))

    
(unless (fboundp 'jm_nextRotation_0) (cl-defgeneric jm_nextRotation_0 (this)))
(cl-defmethod jm_nextRotation_0 ((this AllBinaryHTMLImageRotationAnimation))
  (let ()
    (cl-block jreturn
        (JR.superCall (quote ImageBaseRotationAnimation) (function jm_nextRotation_0) this)
        (jm_updateImage_0 this))))

    
(unless (fboundp 'jm_previousRotation_0) (cl-defgeneric jm_previousRotation_0 (this)))
(cl-defmethod jm_previousRotation_0 ((this AllBinaryHTMLImageRotationAnimation))
  (let ()
    (cl-block jreturn
        (JR.superCall (quote ImageBaseRotationAnimation) (function jm_previousRotation_0) this)
        (jm_updateImage_0 this))))

    
(unless (fboundp 'jm_updateImage_0) (cl-defgeneric jm_updateImage_0 (this)))
(cl-defmethod jm_updateImage_0 ((this AllBinaryHTMLImageRotationAnimation))
  (let (l_canvasSurface)
    (cl-block jreturn
        (setf l_canvasSurface (aref (JR.lexicalField this 'f_canvasSurfaceArray) (JR.lexicalField this 'f_bufferedImageIndex)))
        (jm_save_0 l_canvasSurface)
        (jm_rotateImageCanvasSurfaceClear_4 (JR.lexicalField this 'f_imageRotationUtil) (JR.lexicalField this 'f_originalImage) (aref (JR.lexicalField this 'f_twoImages) (JR.lexicalField this 'f_bufferedImageIndex)) l_canvasSurface (JR.i32 (+ (JR.i32 (jm_getAngle_0 (JR.lexicalField this 'f_angleInfo))) 90)))
        (jm_setAlpha_4 (JR.lexicalField this 'f_alphaProcessor) (JR.lexicalField this 'f_imageModifierUtil) (JR.lexicalField this 'f_originalImage) (aref (JR.lexicalField this 'f_twoImages) (JR.lexicalField this 'f_bufferedImageIndex)) (JR.lexicalField this 'f_alphaP))
        (jm_drawImage_3 (JR.lexicalField this 'f_imageRotationUtil) (JR.lexicalField this 'f_originalImage) (JR.lexicalField this 'f_imageToShow) l_canvasSurface)
        (jm_restore_0 l_canvasSurface)
        (jm_swap_0 this))))

    
(unless (fboundp 'jm_setFrame_1) (cl-defgeneric jm_setFrame_1 (this p1)))
(cl-defmethod jm_setFrame_1 ((this AllBinaryHTMLImageRotationAnimation) l_index)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote ImageBaseRotationAnimation) (function jm_setFrame_1) this l_index)
        (jm_updateImage_0 this))))

    
(unless (fboundp 'jm_swap_0) (cl-defgeneric jm_swap_0 (this)))
(cl-defmethod jm_swap_0 ((this AllBinaryHTMLImageRotationAnimation))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_imageToShow) (aref (JR.lexicalField this 'f_twoImages) (JR.lexicalField this 'f_bufferedImageIndex)))
        (if (= (JR.lexicalField this 'f_bufferedImageIndex) 0)
            (progn
            (setf (JR.lexicalField this 'f_bufferedImageIndex) 1))
            (progn
            (setf (JR.lexicalField this 'f_bufferedImageIndex) 0))))))

    
(unless (fboundp 'jm_paintXY_3) (cl-defgeneric jm_paintXY_3 (this p1 p2 p3)))
(cl-defmethod jm_paintXY_3 ((this AllBinaryHTMLImageRotationAnimation) l_graphics l_x l_y)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_drawImage_4 l_graphics (JR.lexicalField this 'f_imageToShow) l_x l_y (JR.lexicalField this 'f_anchor))))))
(JR.inheritStatics "AllBinaryHTMLImageRotationAnimation" "ImageBaseRotationAnimation")


(JR.classPackage "AllBinaryHTMLImageRotationAnimation" "org.allbinary.animation.image")

