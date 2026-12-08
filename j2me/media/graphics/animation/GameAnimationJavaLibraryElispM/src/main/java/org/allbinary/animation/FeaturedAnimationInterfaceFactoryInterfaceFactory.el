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
;;;; package org.allbinary.animation

(defclass FeaturedAnimationInterfaceFactoryInterfaceFactory (FeaturedResourceFactory)
  ())

(defvar FeaturedAnimationInterfaceFactoryInterfaceFactory.jcell_INSTANCE :jnone)
(defun FeaturedAnimationInterfaceFactoryInterfaceFactory.jstatic_INSTANCE ()
  (when (eq FeaturedAnimationInterfaceFactoryInterfaceFactory.jcell_INSTANCE :jnone) (setq FeaturedAnimationInterfaceFactoryInterfaceFactory.jcell_INSTANCE nil) (setq FeaturedAnimationInterfaceFactoryInterfaceFactory.jcell_INSTANCE (FeaturedAnimationInterfaceFactoryInterfaceFactory.jnew_0)))
  FeaturedAnimationInterfaceFactoryInterfaceFactory.jcell_INSTANCE)
(defun FeaturedAnimationInterfaceFactoryInterfaceFactory.jset_INSTANCE (value) (setq FeaturedAnimationInterfaceFactoryInterfaceFactory.jcell_INSTANCE value))
(gv-define-simple-setter FeaturedAnimationInterfaceFactoryInterfaceFactory.jstatic_INSTANCE FeaturedAnimationInterfaceFactoryInterfaceFactory.jset_INSTANCE)

    
(defun FeaturedAnimationInterfaceFactoryInterfaceFactory.jnew_0 ()
  (let ((this (make-instance 'FeaturedAnimationInterfaceFactoryInterfaceFactory)))
    (FeaturedAnimationInterfaceFactoryInterfaceFactory.jinit_0 this)
    this))

(defun FeaturedAnimationInterfaceFactoryInterfaceFactory.jinit_0 (this)
  (JR.superInit "FeaturedResourceFactory" 0 this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (FeaturedAnimationInterfaceFactoryInterfaceFactory.jstatic_INSTANCE)))))

    
(unless (fboundp 'jm_getRectangle_1) (cl-defgeneric jm_getRectangle_1 (this p1)))
(cl-defmethod jm_getRectangle_1 ((this FeaturedAnimationInterfaceFactoryInterfaceFactory) l_resource)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getRectangleXY_3 this l_resource 0 0)))))

    
(unless (fboundp 'jm_getRectangleXY_3) (cl-defgeneric jm_getRectangleXY_3 (this p1 p2 p3)))
(cl-defmethod jm_getRectangleXY_3 ((this FeaturedAnimationInterfaceFactoryInterfaceFactory) l_resource l_x l_y)
  (let (l_pointFactory l_list l_scale l_size l_featureInterface l_rectangle l_index)
    (cl-block jreturn
        (setf l_pointFactory (PointFactory.jm_getInstance_0))
        (setf l_list (jm_getList_0 this))
        (setf l_scale (jm_intValue_0 (jm_getValue_0 (slot-value (GameConfigurationCentral.jm_getInstance_0) 'f_SCALE))))
        (setf l_size (jm_size_0 (jm_getList_0 this)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_featureInterface (aref (slot-value l_list 'f_objectArray) l_index))
            (if (jm_isFeature_0 l_featureInterface)
                (progn
                (setf l_rectangle (jm_getRectangle_1 l_featureInterface l_resource))
                (if (not (eq l_rectangle (RectangleFactory.jstatic_SINGLETON)))
                    (progn
                    (cl-return-from jreturn (Rectangle.jnew_3 (jm_createXY_2 l_pointFactory l_x l_y) (ash (JR.i32 (* (jm_getWidth_0 l_rectangle) l_scale)) (- (logand 1 31))) (ash (JR.i32 (* (jm_getHeight_0 l_rectangle) l_scale)) (- (logand 1 31))))))))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (JR.throw (JR.newException "Exception" (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "No rectangle available for current feature selection or Resource: ") l_resource)))))))

    
(unless (fboundp 'jm_getProcedural_1) (cl-defgeneric jm_getProcedural_1 (this p1)))
(cl-defmethod jm_getProcedural_1 ((this FeaturedAnimationInterfaceFactoryInterfaceFactory) l_resource)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getBasicAnimationInterfaceFactoryInstance_1 this l_resource)))))

    
(unless (fboundp 'jm_get_1) (cl-defgeneric jm_get_1 (this p1)))
(cl-defmethod jm_get_1 ((this FeaturedAnimationInterfaceFactoryInterfaceFactory) l_resource)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getBasicAnimationInterfaceFactoryInstance_1 this l_resource)))))

    
(unless (fboundp 'jm_getBasicAnimationInterfaceFactoryInstance_1) (cl-defgeneric jm_getBasicAnimationInterfaceFactoryInstance_1 (this p1)))
(cl-defmethod jm_getBasicAnimationInterfaceFactoryInstance_1 ((this FeaturedAnimationInterfaceFactoryInterfaceFactory) l_resource)
  (let (l_list l_resourceTypeAvailableList l_size l_featureInterface l_animationInterfaceFactoryInterface l_index l_stringBuffer l_result l_NO_ANIMATION_AVAILABLE_FROM l_FOR_FACTORIES l_FOR_RESOURCE l_HAS_KEY l_RESOURCES_LABEL l_size2)
    (cl-block jreturn
        (setf l_list (jm_getList_0 this))
        (setf l_resourceTypeAvailableList (BasicArrayListD.jnew_0))
        (setf l_size (jm_size_0 (jm_getList_0 this)))
        (setf l_featureInterface nil)
        (setf l_animationInterfaceFactoryInterface nil)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_featureInterface (aref (slot-value l_list 'f_objectArray) l_index))
            (if (jm_isFeature_0 l_featureInterface)
                (progn
                (jm_add_1 l_resourceTypeAvailableList l_featureInterface)
                (setf l_animationInterfaceFactoryInterface (jm_getBasicAnimationInterfaceFactoryInstance_1 l_featureInterface l_resource))
                (if (not (eq l_animationInterfaceFactoryInterface (NullAnimationFactory.jstatic_NULL_NOT_FOR_USE_ANIMATION_FACTORY)))
                    (progn
                    (cl-return-from jreturn l_animationInterfaceFactoryInterface))))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (if (> (jm_size_0 l_resourceTypeAvailableList) 0)
            (progn
            (setf l_NO_ANIMATION_AVAILABLE_FROM "No animation available from: ")
            (setf l_FOR_FACTORIES " factories: ")
            (setf l_FOR_RESOURCE " for Resource: ")
            (setf l_HAS_KEY " has: ")
            (setf l_RESOURCES_LABEL " resources ")
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer l_NO_ANIMATION_AVAILABLE_FROM)
            (jm_appendint_1 l_stringBuffer (jm_size_0 l_resourceTypeAvailableList))
            (jm_append_1 l_stringBuffer (slot-value (CommonSeps.jm_getInstance_0) 'f_FORWARD_SLASH))
            (jm_appendint_1 l_stringBuffer l_size)
            (jm_append_1 l_stringBuffer l_FOR_FACTORIES)
            (setf l_size2 (jm_size_0 l_resourceTypeAvailableList))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size2)
                    (cl-block jcontinue
                (jm_append_1 l_stringBuffer (JR.toString (jm_get_1 l_resourceTypeAvailableList l_index)))
                (jm_append_1 l_stringBuffer (slot-value (CommonSeps.jm_getInstance_0) 'f_COMMA_SEP)))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (jm_append_1 l_stringBuffer l_FOR_RESOURCE)
            (jm_append_1 l_stringBuffer l_resource)
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (jm_append_1 l_stringBuffer (slot-value (CommonSeps.jm_getInstance_0) 'f_NEW_LINE))
                (setf l_featureInterface (aref (slot-value l_list 'f_objectArray) l_index))
                (if (jm_isFeature_0 l_featureInterface)
                    (progn
                    (jm_append_1 l_stringBuffer (jm_toString_1 (StringUtil.jm_getInstance_0) l_featureInterface))
                    (jm_append_1 l_stringBuffer l_HAS_KEY)
                    (jm_appendint_1 l_stringBuffer (jm_size_0 (jm_getHashtable_0 l_featureInterface)))
                    (jm_append_1 l_stringBuffer l_RESOURCES_LABEL))))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (JR.throw (JR.newException "Exception" (jm_toString_0 l_stringBuffer))))
            (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_featureInterface (aref (slot-value l_list 'f_objectArray) l_index))
                (jm_append_1 l_stringBuffer (jm_toString_0 l_featureInterface))
                (jm_append_1 l_stringBuffer (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE)))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (setf l_result (jm_toString_0 l_stringBuffer))
            (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
            (JR.throw (JR.newException "Exception" (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 l_stringBuffer "No feature resource type available for Resource: ") l_resource) " Resource Factories Available: ") l_result)))))))))
(JR.inheritStatics "FeaturedAnimationInterfaceFactoryInterfaceFactory" "FeaturedResourceFactory")


(JR.classPackage "FeaturedAnimationInterfaceFactoryInterfaceFactory" "org.allbinary.animation")

