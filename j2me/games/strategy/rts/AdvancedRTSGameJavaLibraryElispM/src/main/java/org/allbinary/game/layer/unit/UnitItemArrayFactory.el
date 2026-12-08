;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2006 AllBinary 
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
;;;; package org.allbinary.game.layer.unit

(defclass UnitItemArrayFactory (JObject)
  ((f_commonSeps :initform nil)
   (f_basicColor :initform nil)
   (f_resources :initform nil)))

(JR.registerInterfaces (quote UnitItemArrayFactory) (quote (ItemArraySingletonFactoryInterface )))

(defvar UnitItemArrayFactory.jcell_ITEMS :jnone)
(defun UnitItemArrayFactory.jstatic_ITEMS ()
  (when (eq UnitItemArrayFactory.jcell_ITEMS :jnone) (setq UnitItemArrayFactory.jcell_ITEMS nil) (setq UnitItemArrayFactory.jcell_ITEMS (slot-value (CustomItemUtil.jm_getInstance_0) 'f_CUSTOM_ITEM_ARRAY)))
  UnitItemArrayFactory.jcell_ITEMS)
(defun UnitItemArrayFactory.jset_ITEMS (value) (setq UnitItemArrayFactory.jcell_ITEMS value))
(gv-define-simple-setter UnitItemArrayFactory.jstatic_ITEMS UnitItemArrayFactory.jset_ITEMS)

    
(defun UnitItemArrayFactory.jnew_1 (l_resources)
  (let ((this (make-instance 'UnitItemArrayFactory)))
    (UnitItemArrayFactory.jinit_1 this l_resources)
    this))

(defun UnitItemArrayFactory.jinit_1 (this l_resources)
    (setf (slot-value this 'f_commonSeps) (CommonSeps.jm_getInstance_0))
    (setf (slot-value this 'f_basicColor) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_WHITE))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_resources) l_resources)))
  this)

    
(unless (fboundp 'jm_createFlagItem_2) (cl-defgeneric jm_createFlagItem_2 (this p1 p2)))
(cl-defmethod jm_createFlagItem_2 ((this UnitItemArrayFactory) l_flagResources l_layerInterfaceFactoryInterface)
  (let (l_name l_index)
    (cl-block jreturn
        (setf l_name (slot-value l_flagResources 'f_NAME))
        (setf l_index (JR.indexOf l_name (slot-value (JR.lexicalField this 'f_commonSeps) 'f_SPACE)))
        (if (>= l_index 0)
            (progn
            (setf l_name (JR.substring l_name l_index))))
        (cl-return-from jreturn (jm_createNamedFlagItem_3 this l_flagResources l_name l_layerInterfaceFactoryInterface)))))

    
(unless (fboundp 'jm_createNamedFlagItem_3) (cl-defgeneric jm_createNamedFlagItem_3 (this p1 p2 p3)))
(cl-defmethod jm_createNamedFlagItem_3 ((this UnitItemArrayFactory) l_flagResources l_name l_layerInterfaceFactoryInterface)
  (let (l_IMAGE_CACHE l_image l_item)
    (cl-block jreturn
        (setf l_IMAGE_CACHE (GameFeatureImageCacheFactory.jm_getInstance_0))
        (setf l_image (jm_getWithKey_1 l_IMAGE_CACHE (slot-value l_flagResources 'f_RESOURCE_ICON)))
        (setf l_item (LayerInterfaceFactoryImageItem.jnew_7 l_name l_image (LcduiImageItem.jstatic_LAYOUT_DEFAULT) (slot-value l_flagResources 'f_NAME) (JR.lexicalField this 'f_basicColor) (vector (RTSLayerTextAnimation.jnew_2 (slot-value (RTSGameStrings.jm_getInstance_0) 'f_DRAGGABLE) l_image)) l_layerInterfaceFactoryInterface))
        (cl-return-from jreturn l_item))))

    
(unless (fboundp 'jm_getItems_0) (cl-defgeneric jm_getItems_0 (this)))
(cl-defmethod jm_getItems_0 ((this UnitItemArrayFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (UnitItemArrayFactory.jstatic_ITEMS)))))

    
(unless (fboundp 'jm_getResources_0) (cl-defgeneric jm_getResources_0 (this)))
(cl-defmethod jm_getResources_0 ((this UnitItemArrayFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_resources)))))

    
(unless (fboundp 'jm_indexOf_1) (cl-defgeneric jm_indexOf_1 (this p1)))
(cl-defmethod jm_indexOf_1 ((this UnitItemArrayFactory) l_basicGameResources)
  (let (l_index)
    (cl-block jreturn
        (progn
            (setf l_index (JR.i32 (- (length (JR.lexicalField this 'f_resources)) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (if (eq (aref (JR.lexicalField this 'f_resources) l_index) l_basicGameResources)
                (progn
                (cl-return-from jreturn l_index))))
                (setf l_index (JR.i32 (- l_index 1))))))
        (cl-return-from jreturn (JR.i32 (- 1))))))
(JR.inheritStatics "UnitItemArrayFactory" "ItemArraySingletonFactoryInterface")


(JR.classPackage "UnitItemArrayFactory" "org.allbinary.game.layer.unit")

