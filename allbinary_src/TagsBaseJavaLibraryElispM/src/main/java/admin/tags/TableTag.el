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

(defclass TableTag (PropertiesTag)
  ((f_logUtil :initform nil)
   (f_enabled :initform nil)
   (f_tagHelperFactoryInterface :initform nil)
   (f_tagRequestHelperFactoryInterface :initform nil)
   (f_requestObject :initform nil)
   (f_current :initform nil)
   (f_total :initform nil)))

    
(defun TableTag.jnew_0 ()
  (let ((this (make-instance 'TableTag)))
    (TableTag.jinit_0 this)
    this))

(defun TableTag.jinit_0 (this)
  (JR.superInit "PropertiesTag" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
  (let ()
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAG))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))))
  this)

    
(unless (fboundp 'jm_setIsSelected_1) (cl-defgeneric jm_setIsSelected_1 (this p1)))
(cl-defmethod jm_setIsSelected_1 ((this TableTag) l_enabled)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_enabled) l_enabled))))

    
(unless (fboundp 'jm_isEnabled_0) (cl-defgeneric jm_isEnabled_0 (this)))
(cl-defmethod jm_isEnabled_0 ((this TableTag))
  (let ()
    (cl-block jreturn
        (if (not (jm_isEmpty_1 (StringValidationUtil.jm_getInstance_0) (JR.lexicalField this 'f_enabled)))
            (progn
            (if (or (jm_getFromString_1 (BooleanUtil.jm_getInstance_0) (JR.lexicalField this 'f_enabled)) (= (JR.compareTo (JR.lexicalField this 'f_enabled) "on") 0))
                (progn
                (cl-return-from jreturn t)))))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_setTagHelperFactory_1) (cl-defgeneric jm_setTagHelperFactory_1 (this p1)))
(cl-defmethod jm_setTagHelperFactory_1 ((this TableTag) l_tagHelperFactoryInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_tagHelperFactoryInterface) l_tagHelperFactoryInterface))))

    
(unless (fboundp 'jm_getTagHelperFactoryInterface_0) (cl-defgeneric jm_getTagHelperFactoryInterface_0 (this)))
(cl-defmethod jm_getTagHelperFactoryInterface_0 ((this TableTag))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_tagHelperFactoryInterface)))))

    
(unless (fboundp 'jm_setTagRequestHelperFactory_1) (cl-defgeneric jm_setTagRequestHelperFactory_1 (this p1)))
(cl-defmethod jm_setTagRequestHelperFactory_1 ((this TableTag) l_tagHelperFactoryInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_tagRequestHelperFactoryInterface) l_tagHelperFactoryInterface))))

    
(unless (fboundp 'jm_getTagRequestHelperFactoryInterface_0) (cl-defgeneric jm_getTagRequestHelperFactoryInterface_0 (this)))
(cl-defmethod jm_getTagRequestHelperFactoryInterface_0 ((this TableTag))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_tagRequestHelperFactoryInterface)))))

    
(unless (fboundp 'jm_setCurrent_1) (cl-defgeneric jm_setCurrent_1 (this p1)))
(cl-defmethod jm_setCurrent_1 ((this TableTag) l_current)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_current) l_current))))

    
(unless (fboundp 'jm_getCurrent_0) (cl-defgeneric jm_getCurrent_0 (this)))
(cl-defmethod jm_getCurrent_0 ((this TableTag))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_current)))))

    
(unless (fboundp 'jm_setTotal_1) (cl-defgeneric jm_setTotal_1 (this p1)))
(cl-defmethod jm_setTotal_1 ((this TableTag) l_total)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_total) l_total))))

    
(unless (fboundp 'jm_getTotal_0) (cl-defgeneric jm_getTotal_0 (this)))
(cl-defmethod jm_getTotal_0 ((this TableTag))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_total)))))

    
(unless (fboundp 'jm_drop_0) (cl-defgeneric jm_drop_0 (this)))
(cl-defmethod jm_drop_0 ((this TableTag))
  (let (l_anyType l_addressHelperClass l_method l_result l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_anyType (jm_getInstance_2 (jm_getTagHelperFactoryInterface_0 this) (jm_getPropertiesHashMap_0 this) (JR.lexicalField this 'f_pageContext)))
            (setf l_addressHelperClass (JR.className l_anyType))
            (setf l_method (jm_getMethod_2 l_addressHelperClass "drop" nil))
            (setf l_result (jm_invoke_2 l_method l_anyType nil))
            (cl-return-from jreturn l_result)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to drop table")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_DROP) l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_create_0) (cl-defgeneric jm_create_0 (this)))
(cl-defmethod jm_create_0 ((this TableTag))
  (let (l_anyType l_addressHelperClass l_method l_result l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_anyType (jm_getInstance_2 (jm_getTagHelperFactoryInterface_0 this) (jm_getPropertiesHashMap_0 this) (JR.lexicalField this 'f_pageContext)))
            (setf l_addressHelperClass (JR.className l_anyType))
            (setf l_method (jm_getMethod_2 l_addressHelperClass "create" nil))
            (setf l_result (jm_invoke_2 l_method l_anyType nil))
            (cl-return-from jreturn l_result)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to create table")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "create()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_restore_0) (cl-defgeneric jm_restore_0 (this)))
(cl-defmethod jm_restore_0 ((this TableTag))
  (let (l_anyType l_addressHelperClass l_method l_result l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_anyType (jm_getInstance_2 (jm_getTagHelperFactoryInterface_0 this) (jm_getPropertiesHashMap_0 this) (JR.lexicalField this 'f_pageContext)))
            (setf l_addressHelperClass (JR.className l_anyType))
            (setf l_method (jm_getMethod_2 l_addressHelperClass "restore" nil))
            (setf l_result (jm_invoke_2 l_method l_anyType nil))
            (cl-return-from jreturn l_result)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to restore backup")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "restore()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_backup_0) (cl-defgeneric jm_backup_0 (this)))
(cl-defmethod jm_backup_0 ((this TableTag))
  (let (l_anyType l_addressHelperClass l_method l_result l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_anyType (jm_getInstance_2 (jm_getTagHelperFactoryInterface_0 this) (jm_getPropertiesHashMap_0 this) (JR.lexicalField this 'f_pageContext)))
            (setf l_addressHelperClass (JR.className l_anyType))
            (setf l_method (jm_getMethod_2 l_addressHelperClass "backup" nil))
            (setf l_result (jm_invoke_2 l_method l_anyType nil))
            (cl-return-from jreturn l_result)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to make backup")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "backup()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_insert_0) (cl-defgeneric jm_insert_0 (this)))
(cl-defmethod jm_insert_0 ((this TableTag))
  (let (l_helperClass l_method l_result l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_helperClass (JR.className (JR.lexicalField this 'f_requestObject)))
            (setf l_method (jm_getMethod_2 l_helperClass "insert" nil))
            (setf l_result (jm_invoke_2 l_method (JR.lexicalField this 'f_requestObject) nil))
            (cl-return-from jreturn l_result)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to insert")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "insert()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_delete_0) (cl-defgeneric jm_delete_0 (this)))
(cl-defmethod jm_delete_0 ((this TableTag))
  (let (l_helperClass l_method l_result l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_helperClass (JR.className (JR.lexicalField this 'f_requestObject)))
            (setf l_method (jm_getMethod_2 l_helperClass (slot-value (JR.lexicalField this 'f_commonStrings) 'f_delete) nil))
            (setf l_result (jm_invoke_2 l_method (JR.lexicalField this 'f_requestObject) nil))
            (cl-return-from jreturn l_result)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to delete")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "delete()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_update_0) (cl-defgeneric jm_update_0 (this)))
(cl-defmethod jm_update_0 ((this TableTag))
  (let (l_helperClass l_method l_result l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_helperClass (JR.className (JR.lexicalField this 'f_requestObject)))
            (setf l_method (jm_getMethod_2 l_helperClass "update" nil))
            (setf l_result (jm_invoke_2 l_method (JR.lexicalField this 'f_requestObject) nil))
            (cl-return-from jreturn l_result)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to update")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "update()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_doStartTag_0) (cl-defgeneric jm_doStartTag_0 (this)))
(cl-defmethod jm_doStartTag_0 ((this TableTag))
  (let (l_request l_stringBuffer l_output)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAG))
                (progn
                (setf l_request (jm_getRequest_0 (JR.lexicalField this 'f_pageContext)))
                (setf l_stringBuffer (StringMaker.jnew_0))
                (jm_append_1 l_stringBuffer "TableTag Helper: ")
                (jm_append_1 l_stringBuffer (JR.className (jm_getTagHelperFactoryInterface_0 this)))
                (jm_append_1 l_stringBuffer " Request URI: ")
                (jm_append_1 l_stringBuffer (jm_getRequestURI_0 l_request))
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (slot-value (JR.lexicalField this 'f_tagStrings) 'f_DO_START_TAG))))
            (if (not (null (jm_getTagRequestHelperFactoryInterface_0 this)))
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAG))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "TableTag RequestHelper: " (JR.className (jm_getTagRequestHelperFactoryInterface_0 this))) this (slot-value (JR.lexicalField this 'f_tagStrings) 'f_DO_START_TAG)))))
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAG))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) "TableTag RequestHelper: null" this (slot-value (JR.lexicalField this 'f_tagStrings) 'f_DO_START_TAG))))))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAG))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "TableTag this.getCommand(): " (JR.str (jm_getCommand_0 this))) this (slot-value (JR.lexicalField this 'f_tagStrings) 'f_DO_START_TAG))))
            (if (jm_isEnabled_0 this)
                (progn
                (if (not (null (jm_getCommand_0 this)))
                    (progn
                    (if (or (or (or (or (= (jm_compareTo_1 (jm_getCommand_0 this) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_INSERT)) 0) (= (jm_compareTo_1 (jm_getCommand_0 this) (slot-value (SqlStrings.jm_getInstance_0) 'f_INSERT_INTO)) 0)) (= (jm_compareTo_1 (jm_getCommand_0 this) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_DELETE)) 0)) (= (jm_compareTo_1 (jm_getCommand_0 this) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_UPDATE)) 0)) (= (jm_compareTo_1 (jm_getCommand_0 this) (slot-value (SqlStrings.jm_getInstance_0) 'f_UPDATE)) 0))
                        (progn
                        (setf (JR.lexicalField this 'f_requestObject) (jm_getInstance_2 (jm_getTagRequestHelperFactoryInterface_0 this) (jm_getPropertiesHashMap_0 this) (JR.lexicalField this 'f_pageContext)))))
                    (if (or (= (jm_compareTo_1 (jm_getCommand_0 this) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_INSERT)) 0) (= (jm_compareTo_1 (jm_getCommand_0 this) (slot-value (SqlStrings.jm_getInstance_0) 'f_INSERT_INTO)) 0))
                        (progn
                        (jm_insert_0 this))
                        (if (= (jm_compareTo_1 (jm_getCommand_0 this) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_DELETE)) 0)
                        (progn
                        (jm_delete_0 this))
                        (if (or (= (jm_compareTo_1 (jm_getCommand_0 this) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_UPDATE)) 0) (= (jm_compareTo_1 (jm_getCommand_0 this) (slot-value (SqlStrings.jm_getInstance_0) 'f_UPDATE)) 0))
                        (progn
                        (jm_update_0 this)))))
                    (if (= (jm_compareTo_1 (jm_getCommand_0 this) (GLOBALS2.jstatic_BACKUP)) 0)
                        (progn
                        (setf l_output (jm_backup_0 this))
                        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAGEXTRAOUTPUT))
                            (progn
                            (jm_print_1 (jm_getOut_0 (JR.lexicalField this 'f_pageContext)) (JR.concat l_output "<br />"))))
                        (cl-return-from jreturn (PropertiesTag.jstatic_SKIP_BODY)))
                        (if (= (jm_compareTo_1 (jm_getCommand_0 this) (GLOBALS2.jstatic_RESTORE)) 0)
                        (progn
                        (jm_put_2 (jm_getPropertiesHashMap_0 this) "current" (jm_getCurrent_0 this))
                        (jm_put_2 (jm_getPropertiesHashMap_0 this) "total" (jm_getTotal_0 this))
                        (setf l_output (jm_restore_0 this))
                        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAGEXTRAOUTPUT))
                            (progn
                            (jm_print_1 (jm_getOut_0 (JR.lexicalField this 'f_pageContext)) (JR.concat l_output "<br />"))))
                        (cl-return-from jreturn (PropertiesTag.jstatic_SKIP_BODY)))
                        (if (= (jm_compareTo_1 (jm_getCommand_0 this) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_DROP)) 0)
                        (progn
                        (setf l_output (jm_drop_0 this))
                        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAGEXTRAOUTPUT))
                            (progn
                            (jm_print_1 (jm_getOut_0 (JR.lexicalField this 'f_pageContext)) (JR.concat l_output "<br />"))))
                        (cl-return-from jreturn (PropertiesTag.jstatic_SKIP_BODY)))
                        (if (= (jm_compareTo_1 (jm_getCommand_0 this) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CREATE)) 0)
                        (progn
                        (setf l_output (jm_create_0 this))
                        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAGEXTRAOUTPUT))
                            (progn
                            (jm_print_1 (jm_getOut_0 (JR.lexicalField this 'f_pageContext)) (JR.concat l_output "<br />"))))
                        (cl-return-from jreturn (PropertiesTag.jstatic_SKIP_BODY)))
                        (if (= (jm_compareTo_1 (jm_getCommand_0 this) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_INSERT)) 0)
                        (progn
                        (setf l_output (jm_insert_0 this))
                        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAGEXTRAOUTPUT))
                            (progn
                            (jm_print_1 (jm_getOut_0 (JR.lexicalField this 'f_pageContext)) (JR.concat l_output "<br />")))))
                        (if (= (jm_compareTo_1 (jm_getCommand_0 this) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_DELETE)) 0)
                        (progn
                        (setf l_output (jm_delete_0 this))
                        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAGEXTRAOUTPUT))
                            (progn
                            (jm_print_1 (jm_getOut_0 (JR.lexicalField this 'f_pageContext)) (JR.concat l_output "<br />")))))
                        (if (= (jm_compareTo_1 (jm_getCommand_0 this) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_UPDATE)) 0)
                        (progn
                        (setf l_output (jm_update_0 this))
                        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAGEXTRAOUTPUT))
                            (progn
                            (jm_print_1 (jm_getOut_0 (JR.lexicalField this 'f_pageContext)) (JR.concat l_output "<br />"))))))))))))))))
            (cl-return-from jreturn (PropertiesTag.jstatic_EVAL_BODY_INCLUDE))) (error (cond
 ((JR.catchMatches jcaught (quote (LicensingException ))) (let ((l_e (JR.caught jcaught)))
            (AbResponseHandler.jm_sendJspTagLicensingRedirect_2 (JR.lexicalField this 'f_pageContext) l_e)
            (cl-return-from jreturn (PropertiesTag.jstatic_SKIP_BODY))))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (AbResponseHandler.jm_sendJspTagRedirect_2 (JR.lexicalField this 'f_pageContext) l_e)
            (cl-return-from jreturn (PropertiesTag.jstatic_SKIP_BODY)))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "TableTag" "PropertiesTag")


(JR.classPackage "TableTag" "admin.tags")

