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

(defclass InventoryRequestHelper (ModifyTable)
  ((f_logUtil :initform nil)
   (f_basicItemData :initform nil)
   (f_itemInterface :initform nil)))

    
(defun InventoryRequestHelper.jnew_2 (l_propertiesHashMap l_pageContext)
  (let ((this (make-instance 'InventoryRequestHelper)))
    (InventoryRequestHelper.jinit_2 this l_propertiesHashMap l_pageContext)
    this))

(defun InventoryRequestHelper.jinit_2 (this l_propertiesHashMap l_pageContext)
  (JR.superInit "ModifyTable" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_basicItemData) (BasicItemData.jm_getInstance_0))
    
  (let (l_inventoryTag l_itemView)
    (cl-block jreturn
        (setf l_inventoryTag (jm_get_1 l_propertiesHashMap (AbTagData.jstatic_PARENT)))
        (setf l_itemView (jm_getInventoryItemView_1 (InventoryItemViewParentTagHelper.jm_getInstance_0) l_inventoryTag))
        (setf (JR.lexicalField this 'f_itemInterface) (jm_getItemInterface_0 l_itemView))))
  this)

    
(unless (fboundp 'jm_insert_0) (cl-defgeneric jm_insert_0 (this)))
(cl-defmethod jm_insert_0 ((this InventoryRequestHelper))
  (let (l_dataMappingInterface l_values l_success l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_dataMappingInterface (jm_getItemInterface_0 this))
            (setf l_values (jm_toVector_0 l_dataMappingInterface))
            (jm_insert_1 (jm_getInventoryEntityInstance_0 (InventoryEntityFactory.jm_getInstance_0)) l_values)
            (setf l_success "Successfully Added Product")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_success this "insert()")))
            (cl-return-from jreturn l_success)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to add item to Inventory")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "insert()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_delete_0) (cl-defgeneric jm_delete_0 (this)))
(cl-defmethod jm_delete_0 ((this InventoryRequestHelper))
  (let (l_dataMappingInterface l_id l_stringBuffer l_success l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_dataMappingInterface (jm_getItemInterface_0 this))
            (setf l_id (jm_getKey_0 l_dataMappingInterface))
            (jm_deleteWhere_2 (jm_getInventoryEntityInstance_0 (InventoryEntityFactory.jm_getInstance_0)) (slot-value (JR.lexicalField this 'f_basicItemData) 'f_ID) l_id)
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer "Successfully Removed the item with ")
            (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_basicItemData) 'f_ID))
            (jm_append_1 l_stringBuffer "=")
            (jm_append_1 l_stringBuffer l_id)
            (jm_append_1 l_stringBuffer " from to the Inventory table")
            (setf l_success (jm_toString_0 l_stringBuffer))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_success this (slot-value (JR.lexicalField this 'f_tagStrings) 'f_DO_START_TAG))))
            (cl-return-from jreturn l_success)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to remove item with from Inventory")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_tagStrings) 'f_DO_START_TAG) l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_update_0) (cl-defgeneric jm_update_0 (this)))
(cl-defmethod jm_update_0 ((this InventoryRequestHelper))
  (let (l_success l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_delete_0 this)
            (jm_insert_0 this)
            (setf l_success "Item Successfully Updated")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_success this "update()")))
            (cl-return-from jreturn l_success)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed To Update Item")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "update()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getItemInterface_0) (cl-defgeneric jm_getItemInterface_0 (this)))
(cl-defmethod jm_getItemInterface_0 ((this InventoryRequestHelper))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_itemInterface)))))
(JR.inheritStatics "InventoryRequestHelper" "ModifyTable")


(JR.classPackage "InventoryRequestHelper" "admin.taghelpers")

