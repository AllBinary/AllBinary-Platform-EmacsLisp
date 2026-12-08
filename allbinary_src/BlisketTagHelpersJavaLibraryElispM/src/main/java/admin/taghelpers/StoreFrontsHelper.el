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

(defclass StoreFrontsHelper (BasicTable)
  ((f_logUtil :initform nil)
   (f_portion :initform nil)
   (f_commonPhoneStrings :initform nil)))

(defvar StoreFrontsHelper.jcell_CLASS :jnone)
(defun StoreFrontsHelper.jstatic_CLASS ()
  (when (eq StoreFrontsHelper.jcell_CLASS :jnone) (setq StoreFrontsHelper.jcell_CLASS nil) (setq StoreFrontsHelper.jcell_CLASS "class"))
  StoreFrontsHelper.jcell_CLASS)
(defun StoreFrontsHelper.jset_CLASS (value) (setq StoreFrontsHelper.jcell_CLASS value))
(gv-define-simple-setter StoreFrontsHelper.jstatic_CLASS StoreFrontsHelper.jset_CLASS)

(defvar StoreFrontsHelper.jcell_TEXT :jnone)
(defun StoreFrontsHelper.jstatic_TEXT ()
  (when (eq StoreFrontsHelper.jcell_TEXT :jnone) (setq StoreFrontsHelper.jcell_TEXT nil) (setq StoreFrontsHelper.jcell_TEXT "text"))
  StoreFrontsHelper.jcell_TEXT)
(defun StoreFrontsHelper.jset_TEXT (value) (setq StoreFrontsHelper.jcell_TEXT value))
(gv-define-simple-setter StoreFrontsHelper.jstatic_TEXT StoreFrontsHelper.jset_TEXT)

    
(defun StoreFrontsHelper.jnew_2 (l_hashMap l_pageContext)
  (let ((this (make-instance 'StoreFrontsHelper)))
    (StoreFrontsHelper.jinit_2 this l_hashMap l_pageContext)
    this))

(defun StoreFrontsHelper.jinit_2 (this l_hashMap l_pageContext)
  (JR.superInit "BasicTable" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    (setf (slot-value this 'f_commonPhoneStrings) (CommonPhoneStrings.jm_getInstance_0))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_portion) (Portion.jnew_1 l_hashMap))))
  this)

    
(unless (fboundp 'jm_drop_0) (cl-defgeneric jm_drop_0 (this)))
(cl-defmethod jm_drop_0 ((this StoreFrontsHelper))
  (let (l_success l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_success (jm_dropTable_0 (jm_getStoreFrontsEntityInstance_0 (StoreFrontsEntityFactory.jm_getInstance_0))))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_success this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_DROP))))
            (cl-return-from jreturn l_success)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to drop storefronts table")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_DROP) l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_create_0) (cl-defgeneric jm_create_0 (this)))
(cl-defmethod jm_create_0 ((this StoreFrontsHelper))
  (let (l_success l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_success (jm_createTable_0 (jm_getStoreFrontsEntityInstance_0 (StoreFrontsEntityFactory.jm_getInstance_0))))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_success this "create()")))
            (cl-return-from jreturn l_success)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to create new storefronts table")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "create()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_restore_0) (cl-defgeneric jm_restore_0 (this)))
(cl-defmethod jm_restore_0 ((this StoreFrontsHelper))
  (let (l_success l_result l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_success "Restore Successful")
            (setf l_result (jm_restoreTable_2 (AbSqlTableUtil.jm_getInstance_0) (jm_getStoreFrontsEntityInstance_0 (StoreFrontsEntityFactory.jm_getInstance_0)) (JR.lexicalField this 'f_portion)))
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
(cl-defmethod jm_backup_0 ((this StoreFrontsHelper))
  (let (l_success l_result l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_success "Restore Successful")
            (setf l_result (jm_backupTable_1 (AbSqlTableUtil.jm_getInstance_0) (jm_getStoreFrontsEntityInstance_0 (StoreFrontsEntityFactory.jm_getInstance_0))))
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

    
(unless (fboundp 'jm_generateSelect_0) (cl-defgeneric jm_generateSelect_0 (this)))
(cl-defmethod jm_generateSelect_0 ((this StoreFrontsHelper))
  (let (l_success l_storeNamesVector l_storeSelect l_size l_storeName l_index l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_success (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE))
            (setf l_storeNamesVector (jm_getStoreFrontNames_0 (jm_getStoreFrontsEntityInstance_0 (StoreFrontsEntityFactory.jm_getInstance_0))))
            (setf l_storeSelect (HtmlSelect.jnew_4 (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (slot-value (JR.lexicalField this 'f_commonPhoneStrings) 'f_ONE) (slot-value (StoreFrontData.jm_getInstance_0) 'f_SELECTSTORENAME) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))
            (jm_addAttribute_2 l_storeSelect (StoreFrontsHelper.jstatic_CLASS) (StoreFrontsHelper.jstatic_TEXT))
            (setf l_size (jm_size_0 l_storeNamesVector))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_storeName (jm_get_1 l_storeNamesVector l_index))
                (jm_addOption_1 l_storeSelect l_storeName))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (setf l_success (JR.concat l_success (JR.str l_storeSelect)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_success this "generateSelect()")))
            (cl-return-from jreturn l_success)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to generate storefronts select")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "generateSelect()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "StoreFrontsHelper" "BasicTable")


(JR.classPackage "StoreFrontsHelper" "admin.taghelpers")

