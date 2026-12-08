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

(defclass WorkFlowHelper (BasicTable)
  ((f_logUtil :initform nil)
   (f_hashMap :initform nil)
   (f_pageContext :initform nil)
   (f_portion :initform nil)))

    
(defun WorkFlowHelper.jnew_2 (l_hashMap l_pageContext)
  (let ((this (make-instance 'WorkFlowHelper)))
    (WorkFlowHelper.jinit_2 this l_hashMap l_pageContext)
    this))

(defun WorkFlowHelper.jinit_2 (this l_hashMap l_pageContext)
  (JR.superInit "BasicTable" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_hashMap) l_hashMap)
        (setf (JR.lexicalField this 'f_pageContext) l_pageContext)
        (setf (JR.lexicalField this 'f_portion) (Portion.jnew_1 l_hashMap))))
  this)

    
(unless (fboundp 'jm_drop_0) (cl-defgeneric jm_drop_0 (this)))
(cl-defmethod jm_drop_0 ((this WorkFlowHelper))
  (let (l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (cl-return-from jreturn (jm_dropTable_0 (jm_create2_0 (WorkFlowEntityFactory.jm_getInstance_0))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to drop view info table")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_DROP) l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_create_0) (cl-defgeneric jm_create_0 (this)))
(cl-defmethod jm_create_0 ((this WorkFlowHelper))
  (let (l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (cl-return-from jreturn (jm_createTable_0 (jm_create2_0 (WorkFlowEntityFactory.jm_getInstance_0))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to create workflow table")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "create()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_restore_0) (cl-defgeneric jm_restore_0 (this)))
(cl-defmethod jm_restore_0 ((this WorkFlowHelper))
  (let (l_success l_result l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_success "Restore Successful")
            (setf l_result (jm_restoreTable_2 (AbSqlTableUtil.jm_getInstance_0) (jm_create2_0 (WorkFlowEntityFactory.jm_getInstance_0)) (JR.lexicalField this 'f_portion)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_success this "restore()")))
            (cl-return-from jreturn l_result)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to restore backup")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "restore()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_backup_0) (cl-defgeneric jm_backup_0 (this)))
(cl-defmethod jm_backup_0 ((this WorkFlowHelper))
  (let (l_success l_result l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_success "Restore Successful")
            (setf l_result (jm_backupTable_1 (AbSqlTableUtil.jm_getInstance_0) (jm_create2_0 (WorkFlowEntityFactory.jm_getInstance_0))))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_success this "backup()")))
            (cl-return-from jreturn l_result)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to make backup")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "backup()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "WorkFlowHelper" "BasicTable")


(JR.classPackage "WorkFlowHelper" "admin.taghelpers")

