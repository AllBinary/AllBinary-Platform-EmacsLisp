;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2023 AllBinary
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

(defclass ImageJ2MEScaleUtil (JObject)
  ())

(defvar ImageJ2MEScaleUtil.jcell_instance :jnone)
(defun ImageJ2MEScaleUtil.jstatic_instance ()
  (when (eq ImageJ2MEScaleUtil.jcell_instance :jnone) (setq ImageJ2MEScaleUtil.jcell_instance nil) (setq ImageJ2MEScaleUtil.jcell_instance (ImageJ2MEScaleUtil.jnew_0)))
  ImageJ2MEScaleUtil.jcell_instance)
(defun ImageJ2MEScaleUtil.jset_instance (value) (setq ImageJ2MEScaleUtil.jcell_instance value))
(gv-define-simple-setter ImageJ2MEScaleUtil.jstatic_instance ImageJ2MEScaleUtil.jset_instance)

    
(defun ImageJ2MEScaleUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ImageJ2MEScaleUtil.jstatic_instance)))))

    
(defun ImageJ2MEScaleUtil.jnew_0 ()
  (let ((this (make-instance 'ImageJ2MEScaleUtil)))
    (ImageJ2MEScaleUtil.jinit_0 this)
    this))

(defun ImageJ2MEScaleUtil.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_scaleArray_3) (cl-defgeneric jm_scaleArray_3 (this p1 p2 p3)))
(cl-defmethod jm_scaleArray_3 ((this ImageJ2MEScaleUtil) l_images l_width l_height)
  (let (l_scaledImages l_index)
    (cl-block jreturn
        (setf l_scaledImages (JR.newArray nil (length l_images)))
        (progn
            (setf l_index (length l_images))
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (setf (aref l_scaledImages l_index) (jm_scale_3 this (aref l_images l_index) l_width l_height))))))
        (cl-return-from jreturn l_scaledImages))))

    
(unless (fboundp 'jm_scale_3) (cl-defgeneric jm_scale_3 (this p1 p2 p3)))
(cl-defmethod jm_scale_3 ((this ImageJ2MEScaleUtil) l_image l_width l_height)
  (let (l_sourceWidth l_sourceHeight l_originalData l_scaledData l_heightRatioFactor l_widthRatioFactor l_scaledIndex l_dx l_dy l_index2 l_index l_scaledImage)
    (cl-block jreturn
        (setf l_sourceWidth (jm_getWidth_0 l_image))
        (setf l_sourceHeight (jm_getHeight_0 l_image))
        (setf l_originalData (JR.tagArray "I" (JR.newArray 0 (JR.i32 (* (jm_getWidth_0 l_image) (jm_getHeight_0 l_image))))))
        (jm_getRGB_7 l_image l_originalData 0 (jm_getWidth_0 l_image) 0 0 (jm_getWidth_0 l_image) (jm_getHeight_0 l_image))
        (setf l_scaledData (JR.tagArray "I" (JR.newArray 0 (JR.i32 (* l_width l_height)))))
        (setf l_heightRatioFactor (JR.idiv (JR.i32 (* 8 l_sourceHeight)) l_height))
        (setf l_widthRatioFactor (JR.idiv (JR.i32 (* 8 l_sourceWidth)) l_width))
        (setf l_scaledIndex (JR.i32 (- (length l_scaledData) 1)))
        (setf l_dx 0)
        (setf l_dy 0)
        (progn
            (setf l_index l_height)
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (setf l_dy (ash (JR.i32 (* l_index l_heightRatioFactor)) (- (logand 3 31))))
            (progn
                (setf l_index2 l_width)
                (cl-block jbreak (while (>= (setf l_index2 (JR.i32 (- l_index2 1))) 0)
                    (cl-block jcontinue
                (setf l_dx (ash (JR.i32 (* l_index2 l_widthRatioFactor)) (- (logand 3 31))))
                (setf (aref l_scaledData (prog1 l_scaledIndex (setf l_scaledIndex (JR.i32 (- l_scaledIndex 1))))) (aref l_originalData (JR.i32 (+ (JR.i32 (* l_sourceWidth l_dy)) l_dx))))))))))))
        (setf l_scaledImage (Image.jm_createRGBImage_4 l_scaledData l_width l_height t))
        (cl-return-from jreturn l_scaledImage))))


(JR.classPackage "ImageJ2MEScaleUtil" "org.allbinary.media.image")

