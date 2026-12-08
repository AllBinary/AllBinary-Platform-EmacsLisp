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
;;;; package org.allbinary.game.identification

(defclass GroupFactory (JObject)
  ((f_logUtil :initform nil)
   (f_NULL_GROUP_ARRAY :initform nil)
   (f_list :initform nil)
   (f_index :initform 0)))

(defvar GroupFactory.jcell_instance :jnone)
(defun GroupFactory.jstatic_instance ()
  (when (eq GroupFactory.jcell_instance :jnone) (setq GroupFactory.jcell_instance nil) (setq GroupFactory.jcell_instance (GroupFactory.jnew_0)))
  GroupFactory.jcell_instance)
(defun GroupFactory.jset_instance (value) (setq GroupFactory.jcell_instance value))
(gv-define-simple-setter GroupFactory.jstatic_instance GroupFactory.jset_instance)

(defun GroupFactory.jnew_0 ()
  (let ((this (make-instance 'GroupFactory)))
    (GroupFactory.jinit_0 this)
    this))

(defun GroupFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_NULL_GROUP_ARRAY) (JR.newArray nil 0))
    (setf (slot-value this 'f_list) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_index) 0)
  this)

    
(defun GroupFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GroupFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_getNextGroup_0) (cl-defgeneric jm_getNextGroup_0 (this)))
(cl-defmethod jm_getNextGroup_0 ((this GroupFactory))
  (let (l_group)
    (cl-block jreturn
        (setf l_group (aref (slot-value (JR.lexicalField this 'f_list) 'f_objectArray) (JR.lexicalField this 'f_index)))
        (setf (JR.lexicalField this 'f_index) (JR.i32 (+ (JR.lexicalField this 'f_index) 1)))
        (cl-return-from jreturn l_group))))

    
(unless (fboundp 'jm_getNextGroupByName_1) (cl-defgeneric jm_getNextGroupByName_1 (this p1)))
(cl-defmethod jm_getNextGroupByName_1 ((this GroupFactory) l_name)
  (let (l_group)
    (cl-block jreturn
        (setf l_group (jm_getNextGroup_0 this))
        (jm_setName_1 l_group l_name)
        (cl-return-from jreturn l_group))))

    
(unless (fboundp 'jm_init_2) (cl-defgeneric jm_init_2 (this p1 p2)))
(cl-defmethod jm_init_2 ((this GroupFactory) l_groups l_nameArray)
  (let (l_stringMaker l_stringUtil l_TEAM l_size l_name)
    (cl-block jreturn
        (setf l_stringMaker (StringMaker.jnew_0))
        (setf l_stringUtil (StringUtil.jm_getInstance_0))
        (setf l_TEAM "Team ")
        (jm_clear_0 (JR.lexicalField this 'f_list))
        (setf (JR.lexicalField this 'f_index) 0)
        (setf l_size (jm_size_0 (JR.lexicalField this 'f_list)))
        (setf l_name nil)
        (cl-block jbreak (while (< l_size (JR.i32 l_groups))
                (cl-block jcontinue
            (setf l_name (slot-value l_stringUtil 'f_EMPTY_STRING))
            (if (< l_size (length l_nameArray))
                (progn
                (setf l_name (aref l_nameArray l_size)))
                (progn
                (jm_delete_2 l_stringMaker 0 (jm_length_0 l_stringMaker))
                (setf l_name (jm_toString_0 (jm_appendint_1 (jm_append_1 l_stringMaker l_TEAM) l_size)))))
            (jm_add_1 (JR.lexicalField this 'f_list) (Group.jnew_2 l_name (JR.i16 (JR.i32 (+ l_size 3)))))
            (setf l_size (JR.i32 (+ l_size 1)))))))))


(JR.classPackage "GroupFactory" "org.allbinary.game.identification")

