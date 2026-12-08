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
;;;; package views.admin.inventory.download

(defclass NewValidationView (DownloadableInventoryItemView)
  ())

(JR.registerInterfaces (quote NewValidationView) (quote (ValidationComponentInterface )))

    
(defun NewValidationView.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'NewValidationView)))
    (NewValidationView.jinit_1 this l_transformInfoInterface)
    this))

(defun NewValidationView.jinit_1 (this l_transformInfoInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "DownloadableInventoryItemView" 2 this l_transformInfoInterface (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)) nil)
        (setf (JR.lexicalField this 'f_itemInterface) (BasicItem.jnew_0))
        (setf (JR.lexicalField this 'f_downloadableItem) (DownloadableItem.jnew_1 (jm_getId_0 (JR.lexicalField this 'f_itemInterface))))))
  this)

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this NewValidationView))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (cl-return-from jreturn t)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_toValidationInfoDoc_0) (cl-defgeneric jm_toValidationInfoDoc_0 (this)))
(cl-defmethod jm_toValidationInfoDoc_0 ((this NewValidationView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toValidationInfoNode_1) (cl-defgeneric jm_toValidationInfoNode_1 (this p1)))
(cl-defmethod jm_toValidationInfoNode_1 ((this NewValidationView) l_document)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_validationInfo_0) (cl-defgeneric jm_validationInfo_0 (this)))
(cl-defmethod jm_validationInfo_0 ((this NewValidationView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn "Error Creating New Downloadable Item"))))

    
(unless (fboundp 'jm_getTransformInfoInterface_0) (cl-defgeneric jm_getTransformInfoInterface_0 (this)))
(cl-defmethod jm_getTransformInfoInterface_0 ((this NewValidationView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote DownloadableInventoryItemView) (function jm_getTransformInfoInterface_0) this)))))
(JR.inheritStatics "NewValidationView" "DownloadableInventoryItemView")
(JR.inheritStatics "NewValidationView" "ValidationComponentInterface")


(JR.classPackage "NewValidationView" "views.admin.inventory.download")

