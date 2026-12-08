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

(defclass ModifyTag (HelperTag)
  ((f_logUtil :initform nil)))

    
(defun ModifyTag.jnew_1 (l_tagHelperFactoryInterface)
  (let ((this (make-instance 'ModifyTag)))
    (ModifyTag.jinit_1 this l_tagHelperFactoryInterface)
    this))

(defun ModifyTag.jinit_1 (this l_tagHelperFactoryInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "HelperTag" 1 this l_tagHelperFactoryInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0)) nil)
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAG))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))))
  this)

    
(unless (fboundp 'jm_insert_0) (cl-defgeneric jm_insert_0 (this)))
(cl-defmethod jm_insert_0 ((this ModifyTag))
  (let (l_helperClass l_method l_result l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_helperClass (JR.className (jm_getHelper_0 this)))
            (setf l_method (jm_getMethod_2 l_helperClass "insert" nil))
            (setf l_result (jm_invoke_2 l_method (jm_getHelper_0 this) nil))
            (cl-return-from jreturn l_result)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to insert")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "insert()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_delete_0) (cl-defgeneric jm_delete_0 (this)))
(cl-defmethod jm_delete_0 ((this ModifyTag))
  (let (l_helperClass l_method l_result l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_helperClass (JR.className (jm_getHelper_0 this)))
            (setf l_method (jm_getMethod_2 l_helperClass (slot-value (JR.lexicalField this 'f_commonStrings) 'f_delete) nil))
            (setf l_result (jm_invoke_2 l_method (jm_getHelper_0 this) nil))
            (cl-return-from jreturn l_result)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to delete")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "delete()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_update_0) (cl-defgeneric jm_update_0 (this)))
(cl-defmethod jm_update_0 ((this ModifyTag))
  (let (l_helperClass l_method l_result l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_helperClass (JR.className (jm_getHelper_0 this)))
            (setf l_method (jm_getMethod_2 l_helperClass "update" nil))
            (setf l_result (jm_invoke_2 l_method (jm_getHelper_0 this) nil))
            (cl-return-from jreturn l_result)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to update")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "update()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_doStartTag_0) (cl-defgeneric jm_doStartTag_0 (this)))
(cl-defmethod jm_doStartTag_0 ((this ModifyTag))
  (let (l_request l_stringBuffer l_commonStrings l_output)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAG))
                (progn
                (setf l_request (jm_getRequest_0 (JR.lexicalField this 'f_pageContext)))
                (setf l_stringBuffer (StringMaker.jnew_0))
                (jm_append_1 l_stringBuffer "Command: ")
                (jm_append_1 l_stringBuffer (jm_getCommand_0 this))
                (jm_append_1 l_stringBuffer " Request URI: ")
                (jm_append_1 l_stringBuffer (jm_getRequestURI_0 l_request))
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (slot-value (JR.lexicalField this 'f_tagStrings) 'f_DO_START_TAG))))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAG))
                (progn
                nil))
            (if (not (null (jm_getCommand_0 this)))
                (progn
                (jm_setHelper_0 this)
                (setf l_commonStrings (CommonStrings.jm_getInstance_0))
                (if (= (jm_compareTo_1 (jm_getCommand_0 this) (slot-value l_commonStrings 'f_INSERT)) 0)
                    (progn
                    (setf l_output (jm_insert_0 this))
                    (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAGEXTRAOUTPUT))
                        (progn
                        (jm_print_1 (jm_getOut_0 (JR.lexicalField this 'f_pageContext)) (JR.concat l_output "<br />")))))
                    (if (= (jm_compareTo_1 (jm_getCommand_0 this) (slot-value l_commonStrings 'f_DELETE)) 0)
                    (progn
                    (setf l_output (jm_delete_0 this))
                    (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAGEXTRAOUTPUT))
                        (progn
                        (jm_print_1 (jm_getOut_0 (JR.lexicalField this 'f_pageContext)) (JR.concat l_output "<br />")))))
                    (if (= (jm_compareTo_1 (jm_getCommand_0 this) (slot-value l_commonStrings 'f_UPDATE)) 0)
                    (progn
                    (setf l_output (jm_update_0 this))
                    (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAGEXTRAOUTPUT))
                        (progn
                        (jm_print_1 (jm_getOut_0 (JR.lexicalField this 'f_pageContext)) (JR.concat l_output "<br />"))))))))))
            (cl-return-from jreturn (JR.lexicalField this 'f_EVAL_BODY_INCLUDE))) (error (cond
 ((JR.catchMatches jcaught (quote (LicensingException ))) (let ((l_e (JR.caught jcaught)))
            (AbResponseHandler.jm_sendJspTagLicensingRedirect_2 (JR.lexicalField this 'f_pageContext) l_e)
            (cl-return-from jreturn (HelperTag.jstatic_SKIP_BODY))))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (AbResponseHandler.jm_sendJspTagRedirect_2 (JR.lexicalField this 'f_pageContext) l_e)
            (cl-return-from jreturn (HelperTag.jstatic_SKIP_BODY)))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "ModifyTag" "HelperTag")


(JR.classPackage "ModifyTag" "tags")

