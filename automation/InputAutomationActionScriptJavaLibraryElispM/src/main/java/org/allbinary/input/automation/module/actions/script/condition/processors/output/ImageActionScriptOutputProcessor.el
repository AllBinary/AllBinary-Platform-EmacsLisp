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
;;;; package org.allbinary.input.automation.module.actions.script.condition.processors.output

(defclass ImageActionScriptOutputProcessor (JObject)
  ((f_logUtil :initform nil)))

    
(defun ImageActionScriptOutputProcessor.jnew_0 ()
  (let ((this (make-instance 'ImageActionScriptOutputProcessor)))
    (ImageActionScriptOutputProcessor.jinit_0 this)
    this))

(defun ImageActionScriptOutputProcessor.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun ImageActionScriptOutputProcessor.jm_process_2 (l_imageActionScriptOutputInterface l_frame)
  (let (l_logUtil l_commonStrings l_imageTypes l_vector l_size l_imageType l_imageIOInterface l_index)
    (cl-block jreturn
        (setf l_logUtil (LogUtil.jm_getInstance_0))
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (jm_putF_3 l_logUtil (JR.concat "Start - Processing at: " (jm_toString_0 l_imageActionScriptOutputInterface)) "ImageActionScriptOutputProcessor" (slot-value l_commonStrings 'f_PROCESS))
        (setf l_imageTypes (jm_getImageTypes_0 l_imageActionScriptOutputInterface))
        (setf l_vector (jm_getVector_0 l_imageTypes))
        (setf l_size (jm_size_0 l_vector))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_imageType (jm_get_1 l_vector l_index))
            (setf l_imageIOInterface (InputImageIOInterfaceFactory.jm_getInstance_1 l_imageType))
            (jm_save_1 l_imageIOInterface l_frame))
                (setf l_index (JR.i32 (+ l_index 1)))))))))


(JR.classPackage "ImageActionScriptOutputProcessor" "org.allbinary.input.automation.module.actions.script.condition.processors.output")

