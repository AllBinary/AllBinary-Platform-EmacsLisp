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

(defclass InventoryView (HttpStoreComponentView)
  ((f_logUtil :initform nil)))

(JR.registerInterfaces (quote InventoryView) (quote (DomNodeInterface )))

    
(defun InventoryView.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'InventoryView)))
    (InventoryView.jinit_1 this l_transformInfoInterface)
    this))

(defun InventoryView.jinit_1 (this l_transformInfoInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "HttpStoreComponentView" 1 this l_transformInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0)) nil)))
  this)

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this InventoryView) l_document)
  (let (l_inventoryEntityInterface l_inventoryNode l_itemVector l_size l_itemInterface l_node l_index)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Starting" this "toXmlNode")))
            (setf l_inventoryEntityInterface (jm_getInventoryEntityInstance_0 (InventoryEntityFactory.jm_getInstance_0)))
            (setf l_inventoryNode (jm_createElement_1 l_document (InventoryData.jstatic_INVENTORY)))
            (setf l_itemVector (jm_getItems_1 l_inventoryEntityInterface (StoreFrontFactory.jm_getInstance_1 (jm_getStoreName_0 (jm_getTransformInfoInterface_0 this)))))
            (jm_appendChild_1 l_inventoryNode (ModDomHelper.jm_createNameValueNodes_3 l_document (SearchData.jstatic_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE) (jm_toString_0 (jm_size_0 l_itemVector))))
            (setf l_size (jm_size_0 l_itemVector))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_itemInterface (jm_get_1 l_itemVector l_index))
                (if (not (null l_itemInterface))
                    (progn
                    (setf l_node (jm_toXmlNode_1 (BasicItemView.jnew_2 l_itemInterface (BasicArrayListD.jnew_0)) l_document))
                    (jm_appendChild_1 l_inventoryNode l_node))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Inventory" this "toXmlNode"))))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (cl-return-from jreturn l_inventoryNode)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this "toXmlNode" l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_addDomNodeInterfaces_0) (cl-defgeneric jm_addDomNodeInterfaces_0 (this)))
(cl-defmethod jm_addDomNodeInterfaces_0 ((this InventoryView))
  (let ()
    (cl-block jreturn
        (jm_addDomNodeInterface_1 this this))))

    
(unless (fboundp 'jm_view_0) (cl-defgeneric jm_view_0 (this)))
(cl-defmethod jm_view_0 ((this InventoryView))
  (let (l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_addDomNodeInterfaces_0 this)
            (cl-return-from jreturn (JR.superCall (quote HttpStoreComponentView) (function jm_view_0) this))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to view Inventory")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "view()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "InventoryView" "HttpStoreComponentView")
(JR.inheritStatics "InventoryView" "DomNodeInterface")


(JR.classPackage "InventoryView" "views.generic.inventory")

