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

(defclass HelperTag (PropertiesTag)
  ((f_logUtil :initform nil)
   (f_tagHelperFactoryInterface :initform nil)
   (f_anyType :initform nil)))

    
(defun HelperTag.jnew_1 (l_tagHelperFactoryInterface)
  (let ((this (make-instance 'HelperTag)))
    (HelperTag.jinit_1 this l_tagHelperFactoryInterface)
    this))

(defun HelperTag.jinit_1 (this l_tagHelperFactoryInterface)
  (JR.superInit "PropertiesTag" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
  (let ()
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAG))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))
        (setf (JR.lexicalField this 'f_tagHelperFactoryInterface) l_tagHelperFactoryInterface)))
  this)

    
(unless (fboundp 'jm_setHelper_0) (cl-defgeneric jm_setHelper_0 (this)))
(cl-defmethod jm_setHelper_0 ((this HelperTag))
  (let ()
    (cl-block jreturn
        (if (null (JR.lexicalField this 'f_anyType))
            (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAG))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.unescape "Creating TagHelper with: \\n") (JR.toString (jm_getPropertiesHashMap_0 this))) this "doStartTag")))
            (setf (JR.lexicalField this 'f_anyType) (jm_getInstance_2 (JR.lexicalField this 'f_tagHelperFactoryInterface) (jm_getPropertiesHashMap_0 this) (JR.lexicalField this 'f_pageContext))))))))

    
(unless (fboundp 'jm_getHelper_0) (cl-defgeneric jm_getHelper_0 (this)))
(cl-defmethod jm_getHelper_0 ((this HelperTag))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_anyType)))))

    
(unless (fboundp 'jm_doEndTag_0) (cl-defgeneric jm_doEndTag_0 (this)))
(cl-defmethod jm_doEndTag_0 ((this HelperTag))
  (let ()
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAG))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Tag Ended" this "doEndTag")))
        (setf (JR.lexicalField this 'f_anyType) nil)
        (cl-return-from jreturn (JR.superCall (quote PropertiesTag) (function jm_doEndTag_0) this)))))
(JR.inheritStatics "HelperTag" "PropertiesTag")


(JR.classPackage "HelperTag" "tags")

