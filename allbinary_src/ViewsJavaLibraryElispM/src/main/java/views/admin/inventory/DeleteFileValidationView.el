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
;;;; package views.admin.inventory

(defclass DeleteFileValidationView (InventoryItemView)
  ((f_id :initform nil)))

(JR.registerInterfaces (quote DeleteFileValidationView) (quote (ValidationComponentInterface )))

    
(defun DeleteFileValidationView.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'DeleteFileValidationView)))
    (DeleteFileValidationView.jinit_1 this l_transformInfoInterface)
    this))

(defun DeleteFileValidationView.jinit_1 (this l_transformInfoInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "InventoryItemView" 2 this l_transformInfoInterface (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
     nil)
        (jm_getFormData_0 this)))
  this)

    
(unless (fboundp 'jm_getFormData_0) (cl-defgeneric jm_getFormData_0 (this)))
(cl-defmethod jm_getFormData_0 ((this DeleteFileValidationView))
  (let (l_hashMap)
    (cl-block jreturn
        (setf l_hashMap (jm_toHashMap_0 (RequestParams.jnew_1 (JR.lexicalField this 'f_request))))
        (if (null l_hashMap)
            (progn
            (JR.throw (JR.newException "Exception" "No Request Params Found"))))
        (setf (JR.lexicalField this 'f_id) (jm_get_1 l_hashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_ID))))))

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this DeleteFileValidationView))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (or (null (JR.lexicalField this 'f_id)) (not (jm_isNumber_1 (StringValidationUtil.jm_getInstance_0) (JR.lexicalField this 'f_id))))
                (progn
                (cl-return-from jreturn nil)))
            (setf (JR.lexicalField this 'f_itemInterface) (jm_getItem_1 (jm_getInventoryEntityInstance_0 (InventoryEntityFactory.jm_getInstance_0)) (JR.lexicalField this 'f_id)))
            (if (null (JR.lexicalField this 'f_itemInterface))
                (progn
                (cl-return-from jreturn nil)))
            (cl-return-from jreturn t)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_toValidationInfoDoc_0) (cl-defgeneric jm_toValidationInfoDoc_0 (this)))
(cl-defmethod jm_toValidationInfoDoc_0 ((this DeleteFileValidationView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toValidationInfoNode_1) (cl-defgeneric jm_toValidationInfoNode_1 (this p1)))
(cl-defmethod jm_toValidationInfoNode_1 ((this DeleteFileValidationView) l_document)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_validationInfo_0) (cl-defgeneric jm_validationInfo_0 (this)))
(cl-defmethod jm_validationInfo_0 ((this DeleteFileValidationView))
  (let (l_stringBuffer)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (if (or (null (JR.lexicalField this 'f_id)) (not (jm_isNumber_1 (StringValidationUtil.jm_getInstance_0) (JR.lexicalField this 'f_id))))
                (progn
                (jm_append_1 l_stringBuffer "Id is not valid.<br />")))
            (if (null (jm_getItem_1 (jm_getInventoryEntityInstance_0 (InventoryEntityFactory.jm_getInstance_0)) (JR.lexicalField this 'f_id)))
                (progn
                (jm_append_1 l_stringBuffer "Item does not exist.<br />")))
            (cl-return-from jreturn (jm_toString_0 l_stringBuffer))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (cl-return-from jreturn "Unkown Validation Error.<br />"))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getTransformInfoInterface_0) (cl-defgeneric jm_getTransformInfoInterface_0 (this)))
(cl-defmethod jm_getTransformInfoInterface_0 ((this DeleteFileValidationView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote InventoryItemView) (function jm_getTransformInfoInterface_0) this)))))
(JR.inheritStatics "DeleteFileValidationView" "InventoryItemView")
(JR.inheritStatics "DeleteFileValidationView" "ValidationComponentInterface")


(JR.classPackage "DeleteFileValidationView" "views.admin.inventory")

