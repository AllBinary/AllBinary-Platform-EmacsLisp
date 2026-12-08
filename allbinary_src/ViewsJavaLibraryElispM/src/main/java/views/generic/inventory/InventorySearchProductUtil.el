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
;;;; package views.generic.inventory

(defclass InventorySearchProductUtil (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_ITEM_NOT_FOUND :initform nil)))

(defvar InventorySearchProductUtil.jcell_instance :jnone)
(defun InventorySearchProductUtil.jstatic_instance ()
  (when (eq InventorySearchProductUtil.jcell_instance :jnone) (setq InventorySearchProductUtil.jcell_instance nil) (setq InventorySearchProductUtil.jcell_instance (InventorySearchProductUtil.jnew_0)))
  InventorySearchProductUtil.jcell_instance)
(defun InventorySearchProductUtil.jset_instance (value) (setq InventorySearchProductUtil.jcell_instance value))
(gv-define-simple-setter InventorySearchProductUtil.jstatic_instance InventorySearchProductUtil.jset_instance)

(defun InventorySearchProductUtil.jnew_0 ()
  (let ((this (make-instance 'InventorySearchProductUtil)))
    (InventorySearchProductUtil.jinit_0 this)
    this))

(defun InventorySearchProductUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_ITEM_NOT_FOUND) "Item Not Found.")
  this)

    
(defun InventorySearchProductUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (InventorySearchProductUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_getProduct_3) (cl-defgeneric jm_getProduct_3 (this p1 p2 p3)))
(cl-defmethod jm_getProduct_3 ((this InventorySearchProductUtil) l_abeClientInformation l_searchRequest l_product)
  (let (l_inventoryEntityInterface l_itemInterface l_viewDocumentInterface l_success l_outputStr)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_inventoryEntityInterface (jm_getInventoryEntityInstance_0 (InventoryEntityFactory.jm_getInstance_0)))
            (setf l_itemInterface (jm_getItem_1 l_inventoryEntityInterface l_product))
            (if (not (null l_itemInterface))
                (progn
                (setf l_viewDocumentInterface (TransformStoreDocumentFactory.jm_getInstance_1 l_searchRequest))
                (jm_appendChild_1 (jm_getBaseNode_0 l_viewDocumentInterface) (jm_toXmlNode_1 (BasicItemView.jnew_2 l_itemInterface (BasicArrayListD.jnew_0)) (jm_getDoc_0 l_viewDocumentInterface)))
                (setf l_success (XmlDocumentHelper.jm_toString_1 (jm_getDoc_0 l_viewDocumentInterface)))
                (setf l_outputStr (jm_translate_1 (StoreTransformer.jnew_2 l_abeClientInformation (TransformInfoHttpSearch.jnew_1 l_searchRequest)) l_success))
                (cl-return-from jreturn l_outputStr))
                (progn
                (cl-return-from jreturn (JR.lexicalField this 'f_ITEM_NOT_FOUND))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_PRODUCTSEARCHLOGGINGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this "getProduct" l_e)))
            (JR.throw (JR.newException "Exception" "Failed to getProduct")))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "InventorySearchProductUtil" "views.generic.inventory")

