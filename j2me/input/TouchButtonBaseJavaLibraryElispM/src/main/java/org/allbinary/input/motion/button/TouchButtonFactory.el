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
;;;; package org.allbinary.input.motion.button

(defclass TouchButtonFactory (JObject)
  ((f_LIST :initform nil)
   (f_list :initform nil)
   (f_savedList :initform nil)
   (f_saved :initform nil)))

(defvar TouchButtonFactory.jcell_SINGLETON :jnone)
(defun TouchButtonFactory.jstatic_SINGLETON ()
  (when (eq TouchButtonFactory.jcell_SINGLETON :jnone) (setq TouchButtonFactory.jcell_SINGLETON nil) (setq TouchButtonFactory.jcell_SINGLETON (TouchButtonFactory.jnew_0)))
  TouchButtonFactory.jcell_SINGLETON)
(defun TouchButtonFactory.jset_SINGLETON (value) (setq TouchButtonFactory.jcell_SINGLETON value))
(gv-define-simple-setter TouchButtonFactory.jstatic_SINGLETON TouchButtonFactory.jset_SINGLETON)

    
(defun TouchButtonFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TouchButtonFactory.jstatic_SINGLETON)))))

    
(defun TouchButtonFactory.jnew_0 ()
  (let ((this (make-instance 'TouchButtonFactory)))
    (TouchButtonFactory.jinit_0 this)
    this))

(defun TouchButtonFactory.jinit_0 (this)
    (setf (slot-value this 'f_LIST) (jm_getImmutableInstance_0 (BasicArrayListUtil.jm_getInstance_0)))
    (setf (slot-value this 'f_list) (JR.lexicalField this 'f_LIST))
    (setf (slot-value this 'f_savedList) (JR.lexicalField this 'f_LIST))
    (setf (slot-value this 'f_saved) nil)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_defaultList_0) (cl-defgeneric jm_defaultList_0 (this)))
(cl-defmethod jm_defaultList_0 ((this TouchButtonFactory))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_list) (JR.lexicalField this 'f_LIST))
        (jm_toggle_2 this nil (JR.lexicalField this 'f_LIST)))))

    
(unless (fboundp 'jm_toggle_2) (cl-defgeneric jm_toggle_2 (this p1 p2)))
(cl-defmethod jm_toggle_2 ((this TouchButtonFactory) l_save l_list)
  (let ()
    (cl-block jreturn
        (if (not (eq l_list (jm_getImmutableInstance_0 (BasicArrayListUtil.jm_getInstance_0))))
            (progn
            (setf (JR.lexicalField this 'f_savedList) l_list)
            (if (not (JR.lexicalField this 'f_saved))
                (progn
                (setf (JR.lexicalField this 'f_list) (JR.lexicalField this 'f_savedList)))))
            (progn
            (if l_save
                (progn
                (if (not (JR.lexicalField this 'f_saved))
                    (progn
                    (setf (JR.lexicalField this 'f_saved) t)
                    (setf (JR.lexicalField this 'f_savedList) (JR.lexicalField this 'f_list))
                    (setf (JR.lexicalField this 'f_list) (JR.lexicalField this 'f_LIST)))
                    (progn
                    nil)))
                (progn
                (setf (JR.lexicalField this 'f_list) (JR.lexicalField this 'f_savedList))
                (setf (JR.lexicalField this 'f_saved) nil))))))))

    
(unless (fboundp 'jm_setList_1) (cl-defgeneric jm_setList_1 (this p1)))
(cl-defmethod jm_setList_1 ((this TouchButtonFactory) l_list)
  (let ()
    (cl-block jreturn
        (if (null l_list)
            (progn
            (JR.throw (JR.newException "Exception" "Null List"))))
        (setf (JR.lexicalField this 'f_list) l_list))))

    
(unless (fboundp 'jm_getList_0) (cl-defgeneric jm_getList_0 (this)))
(cl-defmethod jm_getList_0 ((this TouchButtonFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_list)))))


(JR.classPackage "TouchButtonFactory" "org.allbinary.input.motion.button")

