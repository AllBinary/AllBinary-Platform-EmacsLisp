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

(defclass DownloadItemsRequestHelper (ModifyTable)
  ((f_logUtil :initform nil)
   (f_downloadableItem :initform nil)))

    
(defun DownloadItemsRequestHelper.jnew_2 (l_hashMap l_pageContext)
  (let ((this (make-instance 'DownloadItemsRequestHelper)))
    (DownloadItemsRequestHelper.jinit_2 this l_hashMap l_pageContext)
    this))

(defun DownloadItemsRequestHelper.jinit_2 (this l_hashMap l_pageContext)
  (JR.superInit "ModifyTable" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
  (let (l_inventoryTag l_inventoryItemViewParentTagHelper l_downloadableInventoryItemView)
    (cl-block jreturn
        (setf l_inventoryTag (jm_get_1 l_hashMap (AbTagData.jstatic_PARENT)))
        (setf l_inventoryItemViewParentTagHelper (InventoryItemViewParentTagHelper.jm_getInstance_0))
        (setf l_downloadableInventoryItemView (jm_getDownloadableInventoryItemView_1 l_inventoryItemViewParentTagHelper l_inventoryTag))
        (setf (JR.lexicalField this 'f_downloadableItem) (jm_getDownloadableItem_0 l_downloadableInventoryItemView))))
  this)

    
(unless (fboundp 'jm_insert_0) (cl-defgeneric jm_insert_0 (this)))
(cl-defmethod jm_insert_0 ((this DownloadItemsRequestHelper))
  (let (l_vector l_success l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_vector (jm_toVector_0 (JR.lexicalField this 'f_downloadableItem)))
            (jm_insert_1 (jm_getDownloadItemsEntityInstance_0 (DownloadItemsEntityFactory.jm_getInstance_0)) l_vector)
            (setf l_success (JR.concat (JR.concat "Successfully inserted " (jm_getId_0 (JR.lexicalField this 'f_downloadableItem))) " into downloaditems table"))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_success this "insert()")))
            (cl-return-from jreturn l_success)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error (JR.concat (JR.concat "Failed to insert " (jm_getId_0 (JR.lexicalField this 'f_downloadableItem))) " into downloaditems table"))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "inserts()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_delete_0) (cl-defgeneric jm_delete_0 (this)))
(cl-defmethod jm_delete_0 ((this DownloadItemsRequestHelper))
  (let (l_success l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_delete_1 (jm_getDownloadItemsEntityInstance_0 (DownloadItemsEntityFactory.jm_getInstance_0)) (jm_getId_0 (JR.lexicalField this 'f_downloadableItem)))
            (setf l_success "Successfully deleted")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_success this "delete()")))
            (cl-return-from jreturn l_success)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to delete")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "delete()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_update_0) (cl-defgeneric jm_update_0 (this)))
(cl-defmethod jm_update_0 ((this DownloadItemsRequestHelper))
  (let (l_success l_values l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_success "Update Successful")
            (setf l_values (jm_toHashMap_0 (JR.lexicalField this 'f_downloadableItem)))
            (jm_update_1 (jm_getDownloadItemsEntityInstance_0 (DownloadItemsEntityFactory.jm_getInstance_0)) l_values)
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat (jm_getId_0 (JR.lexicalField this 'f_downloadableItem)) (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE)) l_success) this "update()")))
            (cl-return-from jreturn l_success)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error (JR.concat "Failed to update: " (jm_getId_0 (JR.lexicalField this 'f_downloadableItem))))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "update()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "DownloadItemsRequestHelper" "ModifyTable")


(JR.classPackage "DownloadItemsRequestHelper" "admin.taghelpers")

