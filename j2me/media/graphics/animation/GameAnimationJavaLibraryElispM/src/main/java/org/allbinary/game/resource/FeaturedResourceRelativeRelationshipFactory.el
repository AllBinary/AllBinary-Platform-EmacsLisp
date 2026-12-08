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
;;;; package org.allbinary.game.resource

(defclass FeaturedResourceRelativeRelationshipFactory (FeaturedResourceFactory)
  ((f_basicArrayListUtil :initform nil)))

(defvar FeaturedResourceRelativeRelationshipFactory.jcell_INSTANCE :jnone)
(defun FeaturedResourceRelativeRelationshipFactory.jstatic_INSTANCE ()
  (when (eq FeaturedResourceRelativeRelationshipFactory.jcell_INSTANCE :jnone) (setq FeaturedResourceRelativeRelationshipFactory.jcell_INSTANCE nil) (setq FeaturedResourceRelativeRelationshipFactory.jcell_INSTANCE (FeaturedResourceRelativeRelationshipFactory.jnew_0)))
  FeaturedResourceRelativeRelationshipFactory.jcell_INSTANCE)
(defun FeaturedResourceRelativeRelationshipFactory.jset_INSTANCE (value) (setq FeaturedResourceRelativeRelationshipFactory.jcell_INSTANCE value))
(gv-define-simple-setter FeaturedResourceRelativeRelationshipFactory.jstatic_INSTANCE FeaturedResourceRelativeRelationshipFactory.jset_INSTANCE)

    
(defun FeaturedResourceRelativeRelationshipFactory.jnew_0 ()
  (let ((this (make-instance 'FeaturedResourceRelativeRelationshipFactory)))
    (FeaturedResourceRelativeRelationshipFactory.jinit_0 this)
    this))

(defun FeaturedResourceRelativeRelationshipFactory.jinit_0 (this)
  (JR.superInit "FeaturedResourceFactory" 0 this)
    (setf (slot-value this 'f_basicArrayListUtil) (BasicArrayListUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun FeaturedResourceRelativeRelationshipFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (FeaturedResourceRelativeRelationshipFactory.jstatic_INSTANCE)))))

    
(unless (fboundp 'jm_getRelativeRelationshipList_2) (cl-defgeneric jm_getRelativeRelationshipList_2 (this p1 p2)))
(cl-defmethod jm_getRelativeRelationshipList_2 ((this FeaturedResourceRelativeRelationshipFactory) l_resource l_layer)
  (let (l_featureReleaseList l_size l_featureInterface l_list l_index)
    (cl-block jreturn
        (setf l_featureReleaseList (jm_getList_0 this))
        (setf l_size (jm_size_0 (jm_getList_0 this)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_featureInterface (aref (slot-value l_featureReleaseList 'f_objectArray) l_index))
            (if (jm_isFeature_0 l_featureInterface)
                (progn
                (setf l_list (jm_getResourceRelativeRelationshipList_1 l_featureInterface l_resource))
                (if (not (eq l_list (jm_getImmutableInstance_0 (JR.lexicalField this 'f_basicArrayListUtil))))
                    (progn
                    (cl-return-from jreturn (jm_duplicate_2 this l_list l_layer)))))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (JR.throw (JR.newException "Exception" (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "Not available for current feature selection or Resource: ") l_resource)))))))

    
(unless (fboundp 'jm_duplicate_2) (cl-defgeneric jm_duplicate_2 (this p1 p2)))
(cl-defmethod jm_duplicate_2 ((this FeaturedResourceRelativeRelationshipFactory) l_list l_layer)
  (let (l_pointFactory l_newList l_size l_relativeRelationship l_index)
    (cl-block jreturn
        (setf l_pointFactory (PointFactory.jm_getInstance_0))
        (setf l_newList (BasicArrayListD.jnew_0))
        (setf l_size (jm_size_0 l_list))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_relativeRelationship (aref (slot-value l_list 'f_objectArray) l_index))
            (jm_add_1 l_newList (RelativeLayerRelationship.jnew_3 l_layer (jm_createXY_2 l_pointFactory (jm_getX_0 l_relativeRelationship) (jm_getY_0 l_relativeRelationship)) (jm_getImmutableInstance_0 (BasicArrayListUtil.jm_getInstance_0)))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_newList))))
(JR.inheritStatics "FeaturedResourceRelativeRelationshipFactory" "FeaturedResourceFactory")


(JR.classPackage "FeaturedResourceRelativeRelationshipFactory" "org.allbinary.game.resource")

