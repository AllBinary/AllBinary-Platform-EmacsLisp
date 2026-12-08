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
;;;; package tags.generic

(defclass GenericViewTag (TransformTag)
  ((f_logUtil :initform nil)
   (f_output :initform nil)
   (f_file :initform nil)))

    
(defun GenericViewTag.jnew_0 ()
  (let ((this (make-instance 'GenericViewTag)))
    (GenericViewTag.jinit_0 this)
    this))

(defun GenericViewTag.jinit_0 (this)
  (JR.superInit "TransformTag" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
  (let ()
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAG))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))))
  this)

    
(unless (fboundp 'jm_setOutput_1) (cl-defgeneric jm_setOutput_1 (this p1)))
(cl-defmethod jm_setOutput_1 ((this GenericViewTag) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_output) l_value)
        (jm_put_2 (jm_getPropertiesHashMap_0 this) (slot-value (InputOutputTypeData.jm_getInstance_0) 'f_NAME) (JR.lexicalField this 'f_output)))))

    
(unless (fboundp 'jm_setFile_1) (cl-defgeneric jm_setFile_1 (this p1)))
(cl-defmethod jm_setFile_1 ((this GenericViewTag) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_file) l_value)
        (jm_put_2 (jm_getPropertiesHashMap_0 this) (slot-value (InputOutputTypeData.jm_getInstance_0) 'f_FILE) (JR.lexicalField this 'f_file)))))
(JR.inheritStatics "GenericViewTag" "TransformTag")


(JR.classPackage "GenericViewTag" "tags.generic")

