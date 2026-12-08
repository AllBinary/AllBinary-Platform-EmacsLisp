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
;;;; package admin.tags

(defclass StoreFrontsTag (TableTag)
  ((f_logUtil :initform nil)))

    
(defun StoreFrontsTag.jnew_0 ()
  (let ((this (make-instance 'StoreFrontsTag)))
    (StoreFrontsTag.jinit_0 this)
    this))

(defun StoreFrontsTag.jinit_0 (this)
  (JR.superInit "TableTag" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn
        (jm_setTagHelperFactory_1 this (StoreFrontsHelperFactory.jnew_0))
        (jm_setTagRequestHelperFactory_1 this (StoreFrontsRequestHelperFactory.jnew_0))))
  this)

    
(unless (fboundp 'jm_generateSelect_0) (cl-defgeneric jm_generateSelect_0 (this)))
(cl-defmethod jm_generateSelect_0 ((this StoreFrontsTag))
  (let (l_anyType l_method l_result l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_anyType (jm_getInstance_2 (jm_getTagHelperFactoryInterface_0 this) (jm_getPropertiesHashMap_0 this) (JR.lexicalField this 'f_pageContext)))
            (setf l_method (jm_getMethod_2 (JR.className l_anyType) "generateSelect" nil))
            (setf l_result (jm_invoke_2 l_method l_anyType nil))
            (cl-return-from jreturn l_result)) (error (cond
 ((JR.catchMatches jcaught (quote (LicensingException ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e)))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to generate storefronts select")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "generateSelect()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_install_0) (cl-defgeneric jm_install_0 (this)))
(cl-defmethod jm_install_0 ((this StoreFrontsTag))
  (let (l_anyType l_method l_result l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_anyType (jm_getInstance_2 (jm_getTagRequestHelperFactoryInterface_0 this) (jm_getPropertiesHashMap_0 this) (JR.lexicalField this 'f_pageContext)))
            (setf l_method (jm_getMethod_2 (JR.className l_anyType) "install" nil))
            (setf l_result (jm_invoke_2 l_method l_anyType nil))
            (cl-return-from jreturn l_result)) (error (cond
 ((JR.catchMatches jcaught (quote (LicensingException ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e)))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to generate storefronts select")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "generateSelect()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_sendStoreCreatedEmails_0) (cl-defgeneric jm_sendStoreCreatedEmails_0 (this)))
(cl-defmethod jm_sendStoreCreatedEmails_0 ((this StoreFrontsTag))
  (let (l_anyType l_method l_result l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_anyType (jm_getInstance_2 (jm_getTagRequestHelperFactoryInterface_0 this) (jm_getPropertiesHashMap_0 this) (JR.lexicalField this 'f_pageContext)))
            (setf l_method (jm_getMethod_2 (JR.className l_anyType) "sendStoreCreatedEmails" nil))
            (setf l_result (jm_invoke_2 l_method l_anyType nil))
            (cl-return-from jreturn l_result)) (error (cond
 ((JR.catchMatches jcaught (quote (LicensingException ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e)))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to send email")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "sendStoreCreatedEmails()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_doStartTag_0) (cl-defgeneric jm_doStartTag_0 (this)))
(cl-defmethod jm_doStartTag_0 ((this StoreFrontsTag))
  (let (l_storeFrontData)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_isEnabled_0 this)
                (progn
                (if (not (null (jm_getCommand_0 this)))
                    (progn
                    (setf l_storeFrontData (StoreFrontData.jm_getInstance_0))
                    (if (= (jm_compareTo_1 (jm_getCommand_0 this) (slot-value l_storeFrontData 'f_SELECT)) 0)
                        (progn
                        (jm_print_1 (jm_getOut_0 (JR.lexicalField this 'f_pageContext)) (jm_generateSelect_0 this)))
                        (if (= (jm_compareTo_1 (jm_getCommand_0 this) (slot-value l_storeFrontData 'f_INSTALL)) 0)
                        (progn
                        (jm_put_2 (jm_getPropertiesHashMap_0 this) "current" (jm_getCurrent_0 this))
                        (jm_put_2 (jm_getPropertiesHashMap_0 this) "total" (jm_getTotal_0 this))
                        (if (= (jm_intValue_0 (jm_getCurrent_0 this)) (jm_intValue_0 (jm_getTotal_0 this)))
                            (progn
                            (cl-return-from jreturn (TagSupport.jstatic_EVAL_BODY_INCLUDE))))
                        (jm_install_0 this))
                        (if (= (jm_compareTo_1 (jm_getCommand_0 this) (slot-value l_storeFrontData 'f_INSTALL_COMPLETE)) 0)
                        (progn
                        (jm_sendStoreCreatedEmails_0 this))
                        (progn
                        (cl-return-from jreturn (JR.superCall (quote TableTag) (function jm_doStartTag_0) this))))))))))
            (cl-return-from jreturn (TableTag.jstatic_SKIP_BODY))) (error (cond
 ((JR.catchMatches jcaught (quote (LicensingException ))) (let ((l_e (JR.caught jcaught)))
            (AbResponseHandler.jm_sendJspTagLicensingRedirect_2 (JR.lexicalField this 'f_pageContext) l_e)
            (cl-return-from jreturn (TableTag.jstatic_SKIP_BODY))))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (AbResponseHandler.jm_sendJspTagRedirect_2 (JR.lexicalField this 'f_pageContext) l_e)
            (cl-return-from jreturn (TableTag.jstatic_SKIP_BODY)))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "StoreFrontsTag" "TableTag")


(JR.classPackage "StoreFrontsTag" "admin.tags")

