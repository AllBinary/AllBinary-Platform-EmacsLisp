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
;;;; package admin.taghelpers

(defclass WorkFlowRequestHelper (ModifyTable)
  ((f_logUtil :initform nil)
   (f_abeClientInformation :initform nil)
   (f_workFlowInterface :initform nil)))

    
(defun WorkFlowRequestHelper.jnew_2 (l_hashMap l_pageContext)
  (let ((this (make-instance 'WorkFlowRequestHelper)))
    (WorkFlowRequestHelper.jinit_2 this l_hashMap l_pageContext)
    this))

(defun WorkFlowRequestHelper.jinit_2 (this l_hashMap l_pageContext)
  (JR.superInit "ModifyTable" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_abeClientInformation) (ServiceClientInformationInterfaceFactory.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_workFlowInterface) (jm_getInstance_3 (NewWorkFlowFactory.jm_getInstance_0) (JR.lexicalField this 'f_abeClientInformation) l_hashMap l_pageContext))))
  this)

    
(unless (fboundp 'jm_delete_0) (cl-defgeneric jm_delete_0 (this)))
(cl-defmethod jm_delete_0 ((this WorkFlowRequestHelper))
  (let (l_stringUtil l_success l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_stringUtil (StringUtil.jm_getInstance_0))
            (jm_delete_2 (jm_create2_0 (WorkFlowEntityFactory.jm_getInstance_0)) (jm_getName_0 (JR.lexicalField this 'f_workFlowInterface)) (slot-value l_stringUtil 'f_EMPTY_STRING))
            (setf l_success (JR.concat (JR.concat (JR.concat (JR.concat "Successfully Removed the workflow with " (slot-value (WorkFlowData.jm_getInstance_0) 'f_NAME)) "= ") (jm_getName_0 (JR.lexicalField this 'f_workFlowInterface))) " from "))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_success this "delete()")))
            (cl-return-from jreturn l_success)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (condition-case jcaught (progn
                (setf l_error (JR.concat (JR.concat (JR.concat (JR.concat "Failed to remove workflow with " (slot-value (WorkFlowData.jm_getInstance_0) 'f_NAME)) "= ") (jm_getName_0 (JR.lexicalField this 'f_workFlowInterface))) " from "))
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                    (progn
                    (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "delete()" l_e)))
                (JR.throw (JR.newException "Exception" l_e))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e2 (JR.caught jcaught)))
                (setf l_error "Failed to get data from workflowinterface to set error string")
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                    (progn
                    (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "delete()" l_e2)))
                (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_insert_0) (cl-defgeneric jm_insert_0 (this)))
(cl-defmethod jm_insert_0 ((this WorkFlowRequestHelper))
  (let (l_success l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_success "New User Successfully added to the Users Table")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_success this "add()")))
            (cl-return-from jreturn l_success)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to add User")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "add()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_update_0) (cl-defgeneric jm_update_0 (this)))
(cl-defmethod jm_update_0 ((this WorkFlowRequestHelper))
  (let (l_success l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_success "Updated WorkFlow Successfully")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_success this "update()")))
            (cl-return-from jreturn l_success)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to update WorkFlow")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "update()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "WorkFlowRequestHelper" "ModifyTable")


(JR.classPackage "WorkFlowRequestHelper" "admin.taghelpers")

