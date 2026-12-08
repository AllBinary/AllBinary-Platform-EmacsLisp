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
;;;; package admin.tags

(defclass ParentInventoryTagHelper (JObject)
  ())

(defvar ParentInventoryTagHelper.jcell_instance :jnone)
(defun ParentInventoryTagHelper.jstatic_instance ()
  (when (eq ParentInventoryTagHelper.jcell_instance :jnone) (setq ParentInventoryTagHelper.jcell_instance nil) (setq ParentInventoryTagHelper.jcell_instance (ParentInventoryTagHelper.jnew_0)))
  ParentInventoryTagHelper.jcell_instance)
(defun ParentInventoryTagHelper.jset_instance (value) (setq ParentInventoryTagHelper.jcell_instance value))
(gv-define-simple-setter ParentInventoryTagHelper.jstatic_instance ParentInventoryTagHelper.jset_instance)

(defun ParentInventoryTagHelper.jnew_0 ()
  (let ((this (make-instance 'ParentInventoryTagHelper)))
    (ParentInventoryTagHelper.jinit_0 this)
    this))

(defun ParentInventoryTagHelper.jinit_0 (this)
  this)

    
(defun ParentInventoryTagHelper.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ParentInventoryTagHelper.jstatic_instance)))))

    
(unless (fboundp 'jm_isValid_2) (cl-defgeneric jm_isValid_2 (this p1 p2)))
(cl-defmethod jm_isValid_2 ((this ParentInventoryTagHelper) l_tagClass l_parentTag)
  (let (l_stringBuffer)
    (cl-block jreturn
        (if (null l_parentTag)
            (progn
            (JR.throw (JR.newException "Exception" "Must have parent tag.")))
            (if (not (JR.instanceOf l_parentTag 'HelperTag))
            (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer "Must have at least a ")
            (jm_append_1 l_stringBuffer "tags.HelperTag")
            (jm_append_1 l_stringBuffer " as parent")
            (jm_append_1 l_stringBuffer "and not: ")
            (jm_append_1 l_stringBuffer (JR.className l_parentTag))
            (JR.throw (JR.newException "Exception" (jm_toString_0 l_stringBuffer)))))))))


(JR.classPackage "ParentInventoryTagHelper" "admin.tags")

