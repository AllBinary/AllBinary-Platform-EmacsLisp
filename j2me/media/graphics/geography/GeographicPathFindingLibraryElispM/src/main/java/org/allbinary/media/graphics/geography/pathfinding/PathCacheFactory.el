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
;;;; package org.allbinary.media.graphics.geography.pathfinding

(defclass PathCacheFactory (JObject)
  ((f_basicArrayListUtil :initform nil)
   (f_hashtable :initform nil)))

(defvar PathCacheFactory.jcell_pathFactory :jnone)
(defun PathCacheFactory.jstatic_pathFactory ()
  (when (eq PathCacheFactory.jcell_pathFactory :jnone) (setq PathCacheFactory.jcell_pathFactory nil) (setq PathCacheFactory.jcell_pathFactory (PathCacheFactory.jnew_0)))
  PathCacheFactory.jcell_pathFactory)
(defun PathCacheFactory.jset_pathFactory (value) (setq PathCacheFactory.jcell_pathFactory value))
(gv-define-simple-setter PathCacheFactory.jstatic_pathFactory PathCacheFactory.jset_pathFactory)

    
(defun PathCacheFactory.jnew_0 ()
  (let ((this (make-instance 'PathCacheFactory)))
    (PathCacheFactory.jinit_0 this)
    this))

(defun PathCacheFactory.jinit_0 (this)
    (setf (slot-value this 'f_basicArrayListUtil) (BasicArrayListUtil.jm_getInstance_0))
    (setf (slot-value this 'f_hashtable) (jm_createHashtable_0 (StdUtil.jm_getInstance_0)))
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun PathCacheFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (PathCacheFactory.jstatic_pathFactory)))))

    
(unless (fboundp 'jm_getSize_0) (cl-defgeneric jm_getSize_0 (this)))
(cl-defmethod jm_getSize_0 ((this PathCacheFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_size_0 (JR.lexicalField this 'f_hashtable))))))

    
(unless (fboundp 'jm_add_2) (cl-defgeneric jm_add_2 (this p1 p2)))
(cl-defmethod jm_add_2 ((this PathCacheFactory) l_pathId l_list)
  (let ()
    (cl-block jreturn
        (jm_put_2 (JR.lexicalField this 'f_hashtable) l_pathId l_list))))

    
(unless (fboundp 'jm_remove_1) (cl-defgeneric jm_remove_1 (this p1)))
(cl-defmethod jm_remove_1 ((this PathCacheFactory) l_pathId)
  (let ()
    (cl-block jreturn
        (jm_remove_1 (JR.lexicalField this 'f_hashtable) l_pathId))))

    
(unless (fboundp 'jm_removeAll_0) (cl-defgeneric jm_removeAll_0 (this)))
(cl-defmethod jm_removeAll_0 ((this PathCacheFactory))
  (let ()
    (cl-block jreturn
        (jm_clear_0 (JR.lexicalField this 'f_hashtable))
        (if (> (jm_size_0 (JR.lexicalField this 'f_hashtable)) 0)
            (progn
            (JR.throw (JR.newException "Exception" "Did not clear")))))))

    
(unless (fboundp 'jm_getOrCreate_1) (cl-defgeneric jm_getOrCreate_1 (this p1)))
(cl-defmethod jm_getOrCreate_1 ((this PathCacheFactory) l_pathIdInteger)
  (let (l_listCanBeNull)
    (cl-block jreturn
        (setf l_listCanBeNull (jm_get_1 (JR.lexicalField this 'f_hashtable) l_pathIdInteger))
        (if (null l_listCanBeNull)
            (progn
            (setf l_listCanBeNull (jm_getImmutableInstance_0 (JR.lexicalField this 'f_basicArrayListUtil)))))
        (cl-return-from jreturn l_listCanBeNull))))


(JR.classPackage "PathCacheFactory" "org.allbinary.media.graphics.geography.pathfinding")

