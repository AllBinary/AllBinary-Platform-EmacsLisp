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
;;;; package tags

(defclass PropertiesTag (CommandTag)
  ((f_logUtil :initform nil)
   (f_propertiesHashMap :initform nil)))

    
(defun PropertiesTag.jnew_0 ()
  (let ((this (make-instance 'PropertiesTag)))
    (PropertiesTag.jinit_0 this)
    this))

(defun PropertiesTag.jinit_0 (this)
  (JR.superInit "CommandTag" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAG))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))
        (setf (JR.lexicalField this 'f_propertiesHashMap) (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))))
  this)

    
(unless (fboundp 'jm_getPropertiesHashMap_0) (cl-defgeneric jm_getPropertiesHashMap_0 (this)))
(cl-defmethod jm_getPropertiesHashMap_0 ((this PropertiesTag))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_propertiesHashMap)))))

    
(unless (fboundp 'jm_doEndTag_0) (cl-defgeneric jm_doEndTag_0 (this)))
(cl-defmethod jm_doEndTag_0 ((this PropertiesTag))
  (let ()
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAG))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Tag Ended" this "doEndTag")))
        (setf (JR.lexicalField this 'f_propertiesHashMap) (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (cl-return-from jreturn (CommandTag.jstatic_EVAL_PAGE)))))
(JR.inheritStatics "PropertiesTag" "CommandTag")


(JR.classPackage "PropertiesTag" "tags")

