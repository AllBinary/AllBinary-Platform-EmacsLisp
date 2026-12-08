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

(defclass StoreValidationTransformTag (ValidationTransformTag)
  ((f_logUtil :initform nil)
   (f_storeName :initform nil)))

    
(defun StoreValidationTransformTag.jnew_0 ()
  (let ((this (make-instance 'StoreValidationTransformTag)))
    (StoreValidationTransformTag.jinit_0 this)
    this))

(defun StoreValidationTransformTag.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "ValidationTransformTag" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
     nil)))
  this)

    
(unless (fboundp 'jm_setStoreName_1) (cl-defgeneric jm_setStoreName_1 (this p1)))
(cl-defmethod jm_setStoreName_1 ((this StoreValidationTransformTag) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_storeName) l_value)
        (jm_put_2 (jm_getPropertiesHashMap_0 this) (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME) (JR.lexicalField this 'f_storeName)))))

    
(unless (fboundp 'jm_doStartTag_0) (cl-defgeneric jm_doStartTag_0 (this)))
(cl-defmethod jm_doStartTag_0 ((this StoreValidationTransformTag))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAG))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Tag Start" this (slot-value (JR.lexicalField this 'f_tagStrings) 'f_DO_START_TAG))))
            (cl-return-from jreturn (JR.superCall (quote ValidationTransformTag) (function jm_doStartTag_0) this))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (AbResponseHandler.jm_sendJspTagRedirect_2 (JR.lexicalField this 'f_pageContext) l_e)
            (cl-return-from jreturn (ValidationTransformTag.jstatic_SKIP_BODY)))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "StoreValidationTransformTag" "ValidationTransformTag")


(JR.classPackage "StoreValidationTransformTag" "tags")

