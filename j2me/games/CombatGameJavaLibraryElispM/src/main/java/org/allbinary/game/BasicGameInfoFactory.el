;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game

(defclass BasicGameInfoFactory (JObject)
  ((f_currentReleaseIndex :initform 0)
   (f_currentDestroyIndex :initform 0)
   (f_total :initform 0)))

(defvar BasicGameInfoFactory.jcell_SINGLETON :jnone)
(defun BasicGameInfoFactory.jstatic_SINGLETON ()
  (when (eq BasicGameInfoFactory.jcell_SINGLETON :jnone) (setq BasicGameInfoFactory.jcell_SINGLETON nil) (setq BasicGameInfoFactory.jcell_SINGLETON (BasicGameInfoFactory.jnew_0)))
  BasicGameInfoFactory.jcell_SINGLETON)
(defun BasicGameInfoFactory.jset_SINGLETON (value) (setq BasicGameInfoFactory.jcell_SINGLETON value))
(gv-define-simple-setter BasicGameInfoFactory.jstatic_SINGLETON BasicGameInfoFactory.jset_SINGLETON)

    
(defun BasicGameInfoFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (BasicGameInfoFactory.jstatic_SINGLETON)))))

    
(defun BasicGameInfoFactory.jnew_0 ()
  (let ((this (make-instance 'BasicGameInfoFactory)))
    (BasicGameInfoFactory.jinit_0 this)
    this))

(defun BasicGameInfoFactory.jinit_0 (this)
    
    
    
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_init_1) (cl-defgeneric jm_init_1 (this p1)))
(cl-defmethod jm_init_1 ((this BasicGameInfoFactory) l_total)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_currentReleaseIndex) 0)
        (setf (JR.lexicalField this 'f_currentDestroyIndex) 0)
        (setf (JR.lexicalField this 'f_total) l_total))))

    
(unless (fboundp 'jm_isPeaked_0) (cl-defgeneric jm_isPeaked_0 (this)))
(cl-defmethod jm_isPeaked_0 ((this BasicGameInfoFactory))
  (let ()
    (cl-block jreturn
        (if (>= (JR.lexicalField this 'f_currentDestroyIndex) (JR.lexicalField this 'f_total))
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_howManyLeft_0) (cl-defgeneric jm_howManyLeft_0 (this)))
(cl-defmethod jm_howManyLeft_0 ((this BasicGameInfoFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (- (JR.lexicalField this 'f_total) (JR.lexicalField this 'f_currentDestroyIndex)))))))


(JR.classPackage "BasicGameInfoFactory" "org.allbinary.game")

