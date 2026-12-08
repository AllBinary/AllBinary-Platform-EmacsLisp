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

(defclass ImageArrayRotationUtil (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_TOTAL_ANGLE :initform nil)))

(defvar ImageArrayRotationUtil.jcell_instance :jnone)
(defun ImageArrayRotationUtil.jstatic_instance ()
  (when (eq ImageArrayRotationUtil.jcell_instance :jnone) (setq ImageArrayRotationUtil.jcell_instance nil) (setq ImageArrayRotationUtil.jcell_instance (ImageArrayRotationUtil.jnew_0)))
  ImageArrayRotationUtil.jcell_instance)
(defun ImageArrayRotationUtil.jset_instance (value) (setq ImageArrayRotationUtil.jcell_instance value))
(gv-define-simple-setter ImageArrayRotationUtil.jstatic_instance ImageArrayRotationUtil.jset_instance)

(defun ImageArrayRotationUtil.jnew_0 ()
  (let ((this (make-instance 'ImageArrayRotationUtil)))
    (ImageArrayRotationUtil.jinit_0 this)
    this))

(defun ImageArrayRotationUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_TOTAL_ANGLE) "totalAngle: ")
  this)

    
(defun ImageArrayRotationUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ImageArrayRotationUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_process_3) (cl-defgeneric jm_process_3 (this p1 p2 p3)))
(cl-defmethod jm_process_3 ((this ImageArrayRotationUtil) l_imageProcessorInput l_input l_visitor)
  (let (l_totalAngle l_generatedBufferedImage l_bufferedImageArray l_index)
    (cl-block jreturn
        (setf l_totalAngle nil)
        (if (eq l_input (slot-value (JR.lexicalField this 'f_commonStrings) 'f_UP))
            (progn
            (setf l_totalAngle (JR.str (JR.i32 (- 90)))))
            (if (eq l_input (slot-value (JR.lexicalField this 'f_commonStrings) 'f_DOWN))
            (progn
            (setf l_totalAngle (JR.str 90)))
            (progn
            (setf l_totalAngle l_input))))
        (setf l_generatedBufferedImage nil)
        (setf l_bufferedImageArray (jm_getBufferedImageArray_0 l_imageProcessorInput))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (length l_bufferedImageArray))
                (cl-block jcontinue
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.lexicalField this 'f_TOTAL_ANGLE) (JR.str l_totalAngle)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))
            (setf l_generatedBufferedImage (jm_getRotatedImage_2 (ImageJ2SERotationUtil.jm_getInstance_0) (aref l_bufferedImageArray l_index) (jm_intValue_0 l_totalAngle)))
            (jm_visit_3 l_visitor l_generatedBufferedImage l_input l_index))
                (setf l_index (JR.i32 (+ l_index 1)))))))))


(JR.classPackage "ImageArrayRotationUtil" "org.allbinary.media.image")

