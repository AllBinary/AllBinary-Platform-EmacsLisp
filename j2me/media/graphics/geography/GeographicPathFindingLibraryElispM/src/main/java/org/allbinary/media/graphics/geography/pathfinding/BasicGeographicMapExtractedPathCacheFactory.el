;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.media.graphics.geography.pathfinding

(defclass BasicGeographicMapExtractedPathCacheFactory (BaseBasicArrayListCache)
  ((f_maxConcurrentPaths :initform 0)
   (f_maxPaths :initform 0)))

(defvar BasicGeographicMapExtractedPathCacheFactory.jcell_instance :jnone)
(defun BasicGeographicMapExtractedPathCacheFactory.jstatic_instance ()
  (when (eq BasicGeographicMapExtractedPathCacheFactory.jcell_instance :jnone) (setq BasicGeographicMapExtractedPathCacheFactory.jcell_instance nil) (setq BasicGeographicMapExtractedPathCacheFactory.jcell_instance (BasicGeographicMapExtractedPathCacheFactory.jnew_0)))
  BasicGeographicMapExtractedPathCacheFactory.jcell_instance)
(defun BasicGeographicMapExtractedPathCacheFactory.jset_instance (value) (setq BasicGeographicMapExtractedPathCacheFactory.jcell_instance value))
(gv-define-simple-setter BasicGeographicMapExtractedPathCacheFactory.jstatic_instance BasicGeographicMapExtractedPathCacheFactory.jset_instance)

    
(defun BasicGeographicMapExtractedPathCacheFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (BasicGeographicMapExtractedPathCacheFactory.jstatic_instance)))))

    
(defun BasicGeographicMapExtractedPathCacheFactory.jnew_0 ()
  (let ((this (make-instance 'BasicGeographicMapExtractedPathCacheFactory)))
    (BasicGeographicMapExtractedPathCacheFactory.jinit_0 this)
    this))

(defun BasicGeographicMapExtractedPathCacheFactory.jinit_0 (this)
  (JR.superInit "BaseBasicArrayListCache" 0 this)
    
    
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_init_2) (cl-defgeneric jm_init_2 (this p1 p2)))
(cl-defmethod jm_init_2 ((this BasicGeographicMapExtractedPathCacheFactory) l_maxConcurrentPaths l_maxPaths)
  (let (l_index)
    (cl-block jreturn
        (if (/= l_maxConcurrentPaths (JR.lexicalField this 'f_maxConcurrentPaths))
            (progn
            (progn
                (setf l_index l_maxConcurrentPaths)
                (cl-block jbreak (while (>= l_index (JR.lexicalField this 'f_maxConcurrentPaths))
                    (cl-block jcontinue
                (jm_add_1 (JR.lexicalField this 'f_list) (BasicArrayListS.jnew_1 l_maxPaths)))
                    (setf l_index (JR.i32 (- l_index 1))))))
            (setf (JR.lexicalField this 'f_maxConcurrentPaths) l_maxConcurrentPaths)))
        (setf (JR.lexicalField this 'f_maxPaths) l_maxPaths))))

    
(unless (fboundp 'jm_getPath_0) (cl-defgeneric jm_getPath_0 (this)))
(cl-defmethod jm_getPath_0 ((this BasicGeographicMapExtractedPathCacheFactory))
  (let ()
    (cl-block jreturn
        (if (> (jm_size_0 (JR.lexicalField this 'f_list)) 0)
            (progn
            (cl-return-from jreturn (jm_removeAt_1 (JR.lexicalField this 'f_list) 0)))
            (progn
            (cl-return-from jreturn (BasicArrayListS.jnew_1 (JR.lexicalField this 'f_maxPaths))))))))

    
(unless (fboundp 'jm_release_1) (cl-defgeneric jm_release_1 (this p1)))
(cl-defmethod jm_release_1 ((this BasicGeographicMapExtractedPathCacheFactory) l_list)
  (let ()
    (cl-block jreturn
        (jm_clear_0 l_list)
        (jm_add_1 (JR.lexicalField this 'f_list) l_list))))
(JR.inheritStatics "BasicGeographicMapExtractedPathCacheFactory" "BaseBasicArrayListCache")


(JR.classPackage "BasicGeographicMapExtractedPathCacheFactory" "org.allbinary.media.graphics.geography.pathfinding")

